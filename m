From: "ArikRahman" <arik@tamu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Update default.nix
Date: Sun, 24 May 2026 04:19:41 +0000
Message-ID: <523533.patch.d0550bfd993b@nixpkgs.nixlore.dev>
In-Reply-To: <523533@nixpkgs.nixlore.dev>
References: <523533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523533/commits/d0550bfd993b6cc4fcfac32dad8d9e9005226fef
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jank/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/jank/default.nix b/pkgs/development/compilers/jank/default.nix
index e148f4ba8d19..d5c39eae0caf 100644
--- a/pkgs/development/compilers/jank/default.nix
+++ b/pkgs/development/compilers/jank/default.nix
@@ -56,7 +56,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     owner = "jank-lang";
     repo = "jank";
     rev = "86cd33b8edb7504209719f43391a185b84211a0c";
-    hash = "sha256-bvm9jI6D6m0hQ+plQuEVwv25sw+KlKFVvPtsmAc31KE=";
+    hash = "sha256-+AN13Njo7SRynfYuskkS5QSvnRCsjq/DWl3XG4fXit0=";
     fetchSubmodules = true;
   };
 
