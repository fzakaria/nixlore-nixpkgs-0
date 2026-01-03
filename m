From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] complgen: reorder inputs
Date: Sat, 03 Jan 2026 20:54:52 +0000
Message-ID: <476702.patch.d02dcaac40f6@nixpkgs.nixlore.dev>
In-Reply-To: <476702@nixpkgs.nixlore.dev>
References: <476702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476702/commits/d02dcaac40f647775bb4afcd1b366a02a52b716c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60525056252d2f2e9385d8ad82fd336627ddc6c7)
---
 pkgs/by-name/co/complgen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/complgen/package.nix b/pkgs/by-name/co/complgen/package.nix
index 4dc91d645e8d..ecff7db73847 100644
--- a/pkgs/by-name/co/complgen/package.nix
+++ b/pkgs/by-name/co/complgen/package.nix
@@ -1,7 +1,7 @@
 {
+  fetchFromGitHub,
   lib,
   rustPlatform,
-  fetchFromGitHub,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
