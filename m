From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graylogPlugins: remove unused maintainers and lib.platforms let binding
Date: Mon, 06 Apr 2026 14:30:02 +0000
Message-ID: <507285.patch.c27224dea8d9@nixpkgs.nixlore.dev>
In-Reply-To: <507285@nixpkgs.nixlore.dev>
References: <507285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507285/commits/c27224dea8d98be9e9fec5079a0391cd95f85d6d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/graylog/plugins.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/misc/graylog/plugins.nix b/pkgs/tools/misc/graylog/plugins.nix
index 49ae37312f11..cf8c88806e14 100644
--- a/pkgs/tools/misc/graylog/plugins.nix
+++ b/pkgs/tools/misc/graylog/plugins.nix
@@ -9,8 +9,6 @@
 let
   inherit (lib)
     licenses
-    maintainers
-    platforms
     sourceTypes
     ;
 
