From: "ArikRahman" <arik@tamu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Update default.nix
Date: Sun, 24 May 2026 04:19:37 +0000
Message-ID: <523533.patch.34f365d0bcac@nixpkgs.nixlore.dev>
In-Reply-To: <523533@nixpkgs.nixlore.dev>
References: <523533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523533/commits/34f365d0bcac30880d4856b13650fe27ce8360f4
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jank/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/jank/default.nix b/pkgs/development/compilers/jank/default.nix
index e0ef265df821..f4ce3d8946ed 100644
--- a/pkgs/development/compilers/jank/default.nix
+++ b/pkgs/development/compilers/jank/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     owner = "jank-lang";
     repo = "jank";
     rev = "86cd33b8edb7504209719f43391a185b84211a0c";
-    hash = "sha256-vZ/jTwGjoJsHsaOmgrPwUkUSXk8NGBpBkElg21oqB/U=";
+    hash = "sha256-bvm9jI6D6m0hQ+plQuEVwv25sw+KlKFVvPtsmAc31KE=";
   };
 
   buildInputs = [ llvmPackages.llvm ];
