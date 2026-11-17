From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sandhole: 0.10.5 -> 0.10.6
Date: Tue, 17 Nov 2026 01:12:05 +0000
Message-ID: <589272.patch.7f4427d39d29@nixpkgs.nixlore.dev>
In-Reply-To: <589272@nixpkgs.nixlore.dev>
References: <589272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589272/commits/7f4427d39d29ea691ac0496ebf82aec4dc068755
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sandhole/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sandhole/package.nix b/pkgs/by-name/sa/sandhole/package.nix
index 845d55e7f2f3..94d12d59e96a 100644
--- a/pkgs/by-name/sa/sandhole/package.nix
+++ b/pkgs/by-name/sa/sandhole/package.nix
@@ -12,16 +12,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sandhole";
-  version = "0.10.5";
+  version = "0.10.6";
 
   src = fetchFromCodeberg {
     owner = "sandhole";
     repo = "sandhole";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jxjmtAPvXrNODaSh++Rr3GiSGfp3rGt8ThsxdLipx/E=";
+    hash = "sha256-De8gdqV2zFbeNw6j2HteuQXQNfEuEYVUs5SUlCtIhEE=";
   };
 
-  cargoHash = "sha256-RIC4cGibK1mDRp9t4KnXC4ySGMkWdA/8c9mldkGnAT0=";
+  cargoHash = "sha256-+jY4+uFnplKeh2jsOD81t4lbEwehsjSHZBZkQydpEvE=";
 
   nativeBuildInputs = [
     cmake
