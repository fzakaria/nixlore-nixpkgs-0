From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slint-tr-extractor: 1.18.1 -> 1.19.0
Date: Sun, 22 Nov 2026 22:04:27 +0000
Message-ID: <591881.patch.ddd306d8ed26@nixpkgs.nixlore.dev>
In-Reply-To: <591881@nixpkgs.nixlore.dev>
References: <591881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591881/commits/ddd306d8ed26f951f615d1a9953494ec8ad8c7b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slint-tr-extractor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slint-tr-extractor/package.nix b/pkgs/by-name/sl/slint-tr-extractor/package.nix
index 55655863271b..18b752254296 100644
--- a/pkgs/by-name/sl/slint-tr-extractor/package.nix
+++ b/pkgs/by-name/sl/slint-tr-extractor/package.nix
@@ -7,13 +7,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "slint-tr-extractor";
-  version = "1.18.1";
+  version = "1.19.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-QgVPJ607mEOSbKU/o+osZ4rgvKOaf5gBHYwW0TBi1sk=";
+    hash = "sha256-uce3zlT+tsFEYexinJgrupU8uLckJH/7mPitNQX08pQ=";
   };
-  cargoHash = "sha256-/a39Jc29XdirQNWjt4Fu9sUGqAxlB0rtYEiU3Kv1rP0=";
+  cargoHash = "sha256-+Q73frOEZHMWrm69EHKEhyQZMWPa09AXAMpXPhLc4fU=";
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
