From: "potoo0" <wqaz1413@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mihomo-tui: 0.6.0 -> 0.6.1
Date: Sat, 14 Nov 2026 12:26:26 +0000
Message-ID: <588124.patch.bd7c1f56ab0c@nixpkgs.nixlore.dev>
In-Reply-To: <588124@nixpkgs.nixlore.dev>
References: <588124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588124/commits/bd7c1f56ab0c5b5b8d44b2c720905cedbedc772d
X-GitHub-Login: potoo0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/potoo0/mihomo-tui/blob/v0.6.1/CHANGELOG.md
---
 pkgs/by-name/mi/mihomo-tui/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/mihomo-tui/package.nix b/pkgs/by-name/mi/mihomo-tui/package.nix
index 8c86df997ea3..e248496d07a0 100644
--- a/pkgs/by-name/mi/mihomo-tui/package.nix
+++ b/pkgs/by-name/mi/mihomo-tui/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mihomo-tui";
-  version = "0.6.0";
+  version = "0.6.1";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "potoo0";
     repo = "mihomo-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w0W0J/SsEw6go5eRcLzEbGTh4JMxlp4pWjrTddFfpvc=";
+    hash = "sha256-BpPLQVqt/vQGyE0YXbl0dRX6T1U33dz7UKywpflA+V0=";
   };
 
-  cargoHash = "sha256-wHuf+dlqAsD63gJH44w6r3+sPMJdFYxSReuqW8NCyng=";
+  cargoHash = "sha256-cOjvabLwCSNeGSxMT/iSqmeLZ3QpRYXNFLpmW6wmJ+0=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     # build.rs requires Git describe metadata to generate the --version information.
     VERGEN_GIT_DESCRIBE = "v${finalAttrs.version}";
-    VERGEN_BUILD_DATE = "2026-10-31";
+    VERGEN_BUILD_DATE = "2026-11-14";
     VERGEN_DEFAULT_ON_ERROR = "1";
   };
 
