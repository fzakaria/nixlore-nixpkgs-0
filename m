From: "Erlend Hamberg" <erlend@hamberg.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lean4: 4.21.0 -> 4.22.0
Date: Tue, 19 Aug 2025 12:52:41 +0000
Message-ID: <434980.patch.b9ecad413b76@nixpkgs.nixlore.dev>
In-Reply-To: <434980@nixpkgs.nixlore.dev>
References: <434980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434980/commits/b9ecad413b7645f7403d22de78fb9ff5280722b9
X-GitHub-Login: ehamberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lean4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index 931573dad309..b3253fb00b70 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lean4";
-  version = "4.21.0";
+  version = "4.22.0";
 
   # Using a vendored version rather than nixpkgs' version to match the exact version required by
   # Lean.  Apparently, even a slight version change can impact greatly the final performance.
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "leanprover";
     repo = "lean4";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IZSx7KmkLMEob8BmK/Bi4sS5nh78NHPQPJYgedv2+6Y=";
+    hash = "sha256-dRS7ZaC/ipIEneheSoTkKkJ5PFeDnLNt8uUknu1lEHA=";
   };
 
   postPatch =
