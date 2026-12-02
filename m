From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slint-tr-extractor: 1.19.0 -> 1.19.1
Date: Wed, 02 Dec 2026 17:34:37 +0000
Message-ID: <596720.patch.0fc578a41812@nixpkgs.nixlore.dev>
In-Reply-To: <596720@nixpkgs.nixlore.dev>
References: <596720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596720/commits/0fc578a41812ad486a301f92199896dc36c52481
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slint-tr-extractor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slint-tr-extractor/package.nix b/pkgs/by-name/sl/slint-tr-extractor/package.nix
index 18b752254296..aac963678653 100644
--- a/pkgs/by-name/sl/slint-tr-extractor/package.nix
+++ b/pkgs/by-name/sl/slint-tr-extractor/package.nix
@@ -7,13 +7,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "slint-tr-extractor";
-  version = "1.19.0";
+  version = "1.19.1";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-uce3zlT+tsFEYexinJgrupU8uLckJH/7mPitNQX08pQ=";
+    hash = "sha256-rDpImUAhDEZdXHALL2rMkYKYxeqTHkqxKUUybxtAA8I=";
   };
-  cargoHash = "sha256-+Q73frOEZHMWrm69EHKEhyQZMWPa09AXAMpXPhLc4fU=";
+  cargoHash = "sha256-UPJpEWwVoO1C0uOnoOvpXvcd8TtLsqFJTUK5qLDfUFg=";
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
