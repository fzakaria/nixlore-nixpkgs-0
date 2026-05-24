From: "ArikRahman" <arik@tamu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Update default.nix
Date: Sun, 24 May 2026 04:19:39 +0000
Message-ID: <523533.patch.99b51da4431b@nixpkgs.nixlore.dev>
In-Reply-To: <523533@nixpkgs.nixlore.dev>
References: <523533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523533/commits/99b51da4431bf5862887be8cb9aac851f67331dd
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jank/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/jank/default.nix b/pkgs/development/compilers/jank/default.nix
index 6e8bdb0eed53..3f427fe7e8df 100644
--- a/pkgs/development/compilers/jank/default.nix
+++ b/pkgs/development/compilers/jank/default.nix
@@ -97,8 +97,9 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "fortify" ];
 
-  cmakeBuildDir = "./compiler+runtime/build";
-  cmakeDir = "../compiler+runtime";
+  cmakeBuildDir = "compiler+runtime/build";
+  cmakeDir = "compiler+runtime";
+
   cmakeFlags = [
     "-DCMAKE_SKIP_RPATH=ON"
     "-DFETCHCONTENT_SOURCE_DIR_LIBDWARF=${libdwarf-lite-src}"
