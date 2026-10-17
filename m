From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] intel-compute-runtime: 26.31.39395.13 -> 26.35.39758.17
Date: Sat, 17 Oct 2026 12:41:02 +0000
Message-ID: <575234.patch.0b64dbcc1d37@nixpkgs.nixlore.dev>
In-Reply-To: <575234@nixpkgs.nixlore.dev>
References: <575234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575234/commits/0b64dbcc1d374d01561a9350022b3407c1416fed
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-compute-runtime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
index b7147f0bb4dc..6b3cb54240e4 100644
--- a/pkgs/by-name/in/intel-compute-runtime/package.nix
+++ b/pkgs/by-name/in/intel-compute-runtime/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "intel-compute-runtime";
-  version = "26.31.39395.13";
+  version = "26.35.39758.17";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "compute-runtime";
     tag = finalAttrs.version;
-    hash = "sha256-/rZvPEI5EFhkeW2h7ebhtZnrU48N54mCAfkRgM3b1L4=";
+    hash = "sha256-76n2zU+Ww2Xt5SRlLf/A2lLi7o+RuR8ctOiNHZNg13c=";
   };
 
   nativeBuildInputs = [
