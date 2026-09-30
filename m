From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/28] qt5: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:46 +0000
Message-ID: <568700.patch.db9c65dcc751@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/db9c65dcc7512a223604b342006689783da27a1a
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/qtModule.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index db3519cdda51..4d996ff0246b 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -119,6 +119,12 @@ mkDerivation (
         bkchr
       ];
       platforms = platforms.unix;
+      identifiers.cpeParts = {
+        vendor = "qt";
+        product = "qt";
+        inherit version;
+        update = "*";
+      };
     }
     // (args.meta or { });
   }
