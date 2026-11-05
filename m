From: "Katsumi Takeuchi" <contact@recutita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] intel-compute-runtime: 26.31.39395.13 -> 26.40.40196.8
Date: Thu, 05 Nov 2026 08:11:04 +0000
Message-ID: <583509.patch.5ecfac45aef5@nixpkgs.nixlore.dev>
In-Reply-To: <583509@nixpkgs.nixlore.dev>
References: <583509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583509/commits/5ecfac45aef58ae91e7fd4946d2956795963d6ea
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Simonas Kazlauskas <git@kazlauskas.me>
---
 pkgs/by-name/in/intel-compute-runtime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
index 3fb80b399e16..6f4e1f691451 100644
--- a/pkgs/by-name/in/intel-compute-runtime/package.nix
+++ b/pkgs/by-name/in/intel-compute-runtime/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "intel-compute-runtime";
-  version = "26.31.39395.13";
+  version = "26.40.40196.8";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "compute-runtime";
     tag = finalAttrs.version;
-    hash = "sha256-/rZvPEI5EFhkeW2h7ebhtZnrU48N54mCAfkRgM3b1L4=";
+    hash = "sha256-Xzx0ayQHHo5JcokmTyWdcqTFI0nw985sl6Rq+8ouRQA=";
   };
 
   nativeBuildInputs = [
