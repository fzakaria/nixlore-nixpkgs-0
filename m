From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n98-magerun2: 10.1.0 -> 10.2.0
Date: Fri, 04 Dec 2026 10:49:42 +0000
Message-ID: <597457.patch.2d2c1e04bb65@nixpkgs.nixlore.dev>
In-Reply-To: <597457@nixpkgs.nixlore.dev>
References: <597457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597457/commits/2d2c1e04bb65a5560d54b937797285f9fe3287fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n9/n98-magerun2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/n9/n98-magerun2/package.nix b/pkgs/by-name/n9/n98-magerun2/package.nix
index 69dc2110501b..cb5be428f528 100644
--- a/pkgs/by-name/n9/n98-magerun2/package.nix
+++ b/pkgs/by-name/n9/n98-magerun2/package.nix
@@ -8,16 +8,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "n98-magerun2";
-  version = "10.1.0";
+  version = "10.2.0";
 
   src = fetchFromGitHub {
     owner = "netz98";
     repo = "n98-magerun2";
     tag = finalAttrs.version;
-    hash = "sha256-EbUcHK6CGOoaLRyqo2SYUW2aqb/5C/itfh3/VpVe/Qo=";
+    hash = "sha256-hjNMzqA7WAc12nD4xzyFGVu+h+SOXObh8hmsPUknE2g=";
   };
 
-  vendorHash = "sha256-QxsfjbneO7AwqkHx+qqbJvhV344r8TZreWhUeKxBTOE=";
+  vendorHash = "sha256-vZZO6fVBgYcRBDPIC5zJ2vwKpeQ7ULzPP1Hil0nWiDA=";
 
   postInstall = ''
     rm $out/share/php/n98-magerun2/vendor/rmccue/requests/certificates/cacert.pem
