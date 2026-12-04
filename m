From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nono: 0.82.0 -> 0.83.0
Date: Fri, 04 Dec 2026 00:09:22 +0000
Message-ID: <597268.patch.4f846fa254c4@nixpkgs.nixlore.dev>
In-Reply-To: <597268@nixpkgs.nixlore.dev>
References: <597268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597268/commits/4f846fa254c48b04bbe8cb82dc376fab6337316b
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nolabs-ai/nono/compare/v0.82.0...v0.83.0

Changelog: https://github.com/nolabs-ai/nono/blob/refs/tags/v0.83.0/CHANGELOG.md
---
 pkgs/by-name/no/nono/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/nono/package.nix b/pkgs/by-name/no/nono/package.nix
index 4bea910fe9f4..f845d4e436ac 100644
--- a/pkgs/by-name/no/nono/package.nix
+++ b/pkgs/by-name/no/nono/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nono";
-  version = "0.82.0";
+  version = "0.83.0";
 
   __darwinAllowLocalNetworking = true; # required for tests
 
@@ -25,9 +25,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "nolabs-ai";
     repo = "nono";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ilU6U1CPLda1vLNqX48jek31Ql53s7CHEbuVcmD9Rd4=";
+    hash = "sha256-YSCMlB8Nnas+yk7hNN7FOs/yy3BCAR1jlV2y6yvyZT4=";
   };
-  cargoHash = "sha256-7JQfdy1d4fUi5T10/5NY/LwyT2bpiyyTqBEuGTBEWPs=";
+  cargoHash = "sha256-2qkodJHG7quyeenznJ95az9ieDzrJ8VHXwycNfQbFjE=";
 
   nativeBuildInputs = [
     pkg-config
