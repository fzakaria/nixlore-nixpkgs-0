From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig-zlint: 0.7.6 -> 0.7.9
Date: Wed, 16 Jul 2025 21:18:19 +0000
Message-ID: <425920.patch.6fc952e10e3b@nixpkgs.nixlore.dev>
In-Reply-To: <425920@nixpkgs.nixlore.dev>
References: <425920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425920/commits/6fc952e10e3be5f5f8ae2adc78bbe198ff05f024
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/DonIsaac/zlint/releases/tag/v0.7.9
Diff: https://github.com/DonIsaac/zlint/compare/v0.7.6...v0.7.9
---
 pkgs/by-name/zi/zig-zlint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/zig-zlint/package.nix b/pkgs/by-name/zi/zig-zlint/package.nix
index 19a689ba6374..2fb60a954eb3 100644
--- a/pkgs/by-name/zi/zig-zlint/package.nix
+++ b/pkgs/by-name/zi/zig-zlint/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zig-zlint";
-  version = "0.7.6";
+  version = "0.7.9";
 
   src = fetchFromGitHub {
     name = "zlint"; # tests expect this
     owner = "DonIsaac";
     repo = "zlint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S0FhugmrNHCEpIWX7oL1vZ8heikpo/mok7ciTgSdOpg=";
+    hash = "sha256-qJPOFMBvkvF10ixE17pV9X5LX3EyCVzzhrMGx1omTzE=";
   };
 
   nativeBuildInputs = [
