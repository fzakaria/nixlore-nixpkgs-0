From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] abseil-cpp_202508: 20250814.1 -> 20250814.2
Date: Fri, 13 Feb 2026 23:27:03 +0000
Message-ID: <490258.patch.953a83a67992@nixpkgs.nixlore.dev>
In-Reply-To: <490258@nixpkgs.nixlore.dev>
References: <490258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490258/commits/953a83a67992a3e7e0210d5f5b2fb6178584595e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/abseil/abseil-cpp/compare/20250814.1...20250814.2

Changelog: https://github.com/abseil/abseil-cpp/releases/tag/20250814.2
---
 pkgs/by-name/ab/abseil-cpp_202508/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ab/abseil-cpp_202508/package.nix b/pkgs/by-name/ab/abseil-cpp_202508/package.nix
index 5419ae381c67..47079240bfac 100644
--- a/pkgs/by-name/ab/abseil-cpp_202508/package.nix
+++ b/pkgs/by-name/ab/abseil-cpp_202508/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "abseil-cpp";
-  version = "20250814.1";
+  version = "20250814.2";
 
   src = fetchFromGitHub {
     owner = "abseil";
     repo = "abseil-cpp";
     tag = finalAttrs.version;
-    hash = "sha256-SCQDORhmJmTb0CYm15zjEa7dkwc+lpW2s1d4DsMRovI=";
+    hash = "sha256-PCospVD/hnbT/87tRtvick+RIuwAv7DDPGnLG3ZMb3g=";
   };
 
   outputs = [
