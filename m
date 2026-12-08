From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxelar: 0.8.0 -> 0.9.0
Date: Tue, 08 Dec 2026 08:19:46 +0000
Message-ID: <599115.patch.b1e88cc3b3a7@nixpkgs.nixlore.dev>
In-Reply-To: <599115@nixpkgs.nixlore.dev>
References: <599115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599115/commits/b1e88cc3b3a75a54e01bfa3b7d6b277992c8cf70
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/emanuele-em/proxelar/compare/v0.8.0...v0.9.0

Changelog: https://github.com/emanuele-em/proxelar/blob/refs/tags/v0.9.0/CHANGELOG.md
---
 pkgs/by-name/pr/proxelar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proxelar/package.nix b/pkgs/by-name/pr/proxelar/package.nix
index 01713be1f16c..d2fbb93cab04 100644
--- a/pkgs/by-name/pr/proxelar/package.nix
+++ b/pkgs/by-name/pr/proxelar/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proxelar";
-  version = "0.8.0";
+  version = "0.9.0";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "emanuele-em";
     repo = "proxelar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DDJKHYAUY1cpgPuHLbdrcR9iuln1Ph3a6jLuzXn0jSM=";
+    hash = "sha256-3Ai+gZ74y+/8A9K5Tnl5clNUUPMRVQYCzsFweRhpfu4=";
   };
 
-  cargoHash = "sha256-FbUCJd1M4BhQszcjuQZK5Xew9R2q55jJXvFosTOMv9o=";
+  cargoHash = "sha256-ccrQGv31gXyVQXZN4rjmYN7iriM84ZMeXmo8Tbr0EZU=";
 
   nativeBuildInputs = [
     clang
