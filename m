From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstyle: 0.15.3 -> 0.15.4
Date: Sun, 06 Dec 2026 06:49:07 +0000
Message-ID: <598227.patch.35d37767c23d@nixpkgs.nixlore.dev>
In-Reply-To: <598227@nixpkgs.nixlore.dev>
References: <598227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598227/commits/35d37767c23dd2626de594ac2b18049c78e82f11
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/typstyle-rs/typstyle/releases/tag/v0.15.4
Diff: https://github.com/typstyle-rs/typstyle/compare/v0.15.3...v0.15.4
---
 pkgs/by-name/ty/typstyle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typstyle/package.nix b/pkgs/by-name/ty/typstyle/package.nix
index e89239f6054d..ce49656d1bdc 100644
--- a/pkgs/by-name/ty/typstyle/package.nix
+++ b/pkgs/by-name/ty/typstyle/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "typstyle";
-  version = "0.15.3";
+  version = "0.15.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "typstyle-rs";
     repo = "typstyle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YkE0fUxZclLM0Nd2hA2mwWfQo/cBvV9IMH7BF6BmEz8=";
+    hash = "sha256-UulZHa/LZ/SMku1lYJU5ri+yV7GrARaa7z0D1Avpjzg=";
   };
 
-  cargoHash = "sha256-UOy+BMJ9h7+rK5Lsaoh3wItXdR4TJZ6baNDXX98vAQ4=";
+  cargoHash = "sha256-DH5XDIvWtW3YzEaqUSswS1W+qmK/IxTYdcSE3EPM5jc=";
 
   # Disabling tests requiring network access
   checkFlags = [
