From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] szurubooru: use sqlalchemy_1_4
Date: Mon, 20 Jul 2026 22:46:20 +0000
Message-ID: <543999.patch.70b23811cd99@nixpkgs.nixlore.dev>
In-Reply-To: <543999@nixpkgs.nixlore.dev>
References: <543999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543999/commits/70b23811cd994e42bf92eeb096ba64c8869af5f2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, sqlalchemy_1_3 was version 1.4.54 anyway.
---
 pkgs/servers/web-apps/szurubooru/server.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/szurubooru/server.nix b/pkgs/servers/web-apps/szurubooru/server.nix
index 575ccc977009..a2309f694e85 100644
--- a/pkgs/servers/web-apps/szurubooru/server.nix
+++ b/pkgs/servers/web-apps/szurubooru/server.nix
@@ -21,6 +21,8 @@ let
         };
         doCheck = false;
       });
+
+      sqlalchemy = self.sqlalchemy_1_4;
     })
   ];
 
@@ -54,7 +56,7 @@ python.pkgs.buildPythonApplication {
     pyrfc3339
     pytz
     pyyaml
-    sqlalchemy_1_3
+    sqlalchemy
     yt-dlp
   ];
 
