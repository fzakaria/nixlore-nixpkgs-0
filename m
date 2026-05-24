From: "ArikRahman" <arik@tamu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Update default.nix
Date: Sun, 24 May 2026 04:19:42 +0000
Message-ID: <523533.patch.a574796c0a6c@nixpkgs.nixlore.dev>
In-Reply-To: <523533@nixpkgs.nixlore.dev>
References: <523533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523533/commits/a574796c0a6c8b94411976250a8e58f829de5da5
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jank/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/jank/default.nix b/pkgs/development/compilers/jank/default.nix
index d5c39eae0caf..c7057db12773 100644
--- a/pkgs/development/compilers/jank/default.nix
+++ b/pkgs/development/compilers/jank/default.nix
@@ -113,9 +113,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
   checkPhase = ''
-    pushd compiler+runtime
-    ./build/jank-test
-    popd
+      ./jank-test
   '';
 
   meta = with lib; {
