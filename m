From: "jthulhu" <adrien.lc.mathieu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lean4: 4.22 -> 4.23.0
Date: Mon, 15 Sep 2025 13:40:46 +0000
Message-ID: <443165.patch.75a928368d9b@nixpkgs.nixlore.dev>
In-Reply-To: <443165@nixpkgs.nixlore.dev>
References: <443165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443165/commits/75a928368d9be14b976ad7c5f6cba01a1320f2c8
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
- https://github.com/leanprover/lean4/releases/tag/v4.23.0-rc1
- https://github.com/leanprover/lean4/releases/tag/v4.23.0-rc2
- https://github.com/leanprover/lean4/releases/tag/v4.23.0
---
 pkgs/by-name/le/lean4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index b3253fb00b70..565042ebc3d1 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lean4";
-  version = "4.22.0";
+  version = "4.23.0";
 
   # Using a vendored version rather than nixpkgs' version to match the exact version required by
   # Lean.  Apparently, even a slight version change can impact greatly the final performance.
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "leanprover";
     repo = "lean4";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dRS7ZaC/ipIEneheSoTkKkJ5PFeDnLNt8uUknu1lEHA=";
+    hash = "sha256-wcB3HxSNukIOttjrfvDQB5IkmhYG9w/UMeOfCQ1+lvo=";
   };
 
   postPatch =
