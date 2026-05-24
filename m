From: "ArikRahman" <arik@tamu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Update default.nix
Date: Sun, 24 May 2026 04:19:40 +0000
Message-ID: <523533.patch.279af9a8e2b8@nixpkgs.nixlore.dev>
In-Reply-To: <523533@nixpkgs.nixlore.dev>
References: <523533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523533/commits/279af9a8e2b82a409bf2418845692e8c9721d981
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jank/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/jank/default.nix b/pkgs/development/compilers/jank/default.nix
index 3f427fe7e8df..e148f4ba8d19 100644
--- a/pkgs/development/compilers/jank/default.nix
+++ b/pkgs/development/compilers/jank/default.nix
@@ -98,7 +98,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   hardeningDisable = [ "fortify" ];
 
   cmakeBuildDir = "compiler+runtime/build";
-  cmakeDir = "compiler+runtime";
+  cmakeDir = "..";
 
   cmakeFlags = [
     "-DCMAKE_SKIP_RPATH=ON"
