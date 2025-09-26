From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] syncthing: add missing syncthing-folders test
Date: Fri, 26 Sep 2025 00:20:09 +0000
Message-ID: <446197.patch.cc0f5822823d@nixpkgs.nixlore.dev>
In-Reply-To: <446197@nixpkgs.nixlore.dev>
References: <446197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446197/commits/cc0f5822823dd9e88b25e6728a5fde2072767d55
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/syncthing/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index e1a5709cd23a..9e8356ba0425 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -67,6 +67,7 @@ let
         tests = {
           inherit (nixosTests)
             syncthing
+            syncthing-folders
             syncthing-guiPassword
             syncthing-guiPasswordFile
             syncthing-init
