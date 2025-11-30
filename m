From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cordova: 12.0.0 -> 13.0.0
Date: Sun, 30 Nov 2025 12:44:15 +0000
Message-ID: <466558.patch.66fbc3582b5a@nixpkgs.nixlore.dev>
In-Reply-To: <466558@nixpkgs.nixlore.dev>
References: <466558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466558/commits/66fbc3582b5a51d06f531abc8b2242bcd248c934
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cordova/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cordova/package.nix b/pkgs/by-name/co/cordova/package.nix
index 568566383c11..079a5ceea088 100644
--- a/pkgs/by-name/co/cordova/package.nix
+++ b/pkgs/by-name/co/cordova/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "cordova";
-  version = "12.0.0";
+  version = "13.0.0";
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "cordova-cli";
     tag = version;
-    hash = "sha256-fEV7NlRcRpyeRplsdXHI2U4/89DsvKQpVwHD5juiNPo=";
+    hash = "sha256-GJTrFGrUzSQ/Hsphn0zkjFYQkFw5i7ntc8HqIYdOYL4=";
   };
 
-  npmDepsHash = "sha256-ZMxZiwCgqzOBwDXeTfIEwqFVdM9ysWeE5AbX7rUdwIc=";
+  npmDepsHash = "sha256-y81NdwF+RU20jmCi+Fou3Vc9ivt1x8JOj7biAsuSYDg=";
 
   dontNpmBuild = true;
 
