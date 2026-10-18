From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syswatch: 0.14.3 -> 0.14.4
Date: Sun, 18 Oct 2026 10:28:54 +0000
Message-ID: <575557.patch.8ebe57122c2b@nixpkgs.nixlore.dev>
In-Reply-To: <575557@nixpkgs.nixlore.dev>
References: <575557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575557/commits/8ebe57122c2b983e51d19d9955b2b638b0ebcd5e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/matthart1983/syswatch/compare/v0.14.3...v0.14.4

Changelog: https://github.com/matthart1983/syswatch/releases/tag/v0.14.4
---
 pkgs/by-name/sy/syswatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syswatch/package.nix b/pkgs/by-name/sy/syswatch/package.nix
index 7fb2fd3a82ac..9883c91e48b4 100644
--- a/pkgs/by-name/sy/syswatch/package.nix
+++ b/pkgs/by-name/sy/syswatch/package.nix
@@ -7,18 +7,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "syswatch";
-  version = "0.14.3";
+  version = "0.14.4";
 
   src = fetchFromGitHub {
     owner = "matthart1983";
     repo = "syswatch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-39GA6OnrCRKlqFN7guaPzOXXdSnpFjjSNMU9Iie38lA=";
+    hash = "sha256-nds/J4BN61hxuZYKafW/vvyyzOyFWltL57Mm7nECZfs=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-sokTz+OFFsDn6SbZ9lXoCgXz6iFPOOEMheF16aLKFAc=";
+  cargoHash = "sha256-TV1MNGARJlkCuuRBAeo9P1+USK247d6bj8UyZFUcsms=";
 
   nativeCheckInputs = [ versionCheckHook ];
 
