From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] abseil-cpp_202505: 20250512.1 -> 20250512.2
Date: Fri, 13 Feb 2026 23:27:02 +0000
Message-ID: <490258.patch.f29056c5b975@nixpkgs.nixlore.dev>
In-Reply-To: <490258@nixpkgs.nixlore.dev>
References: <490258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490258/commits/f29056c5b975fe75379b61151d61d6a94f5b4d58
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/abseil/abseil-cpp/compare/20250512.1...20250512.2

Changelog: https://github.com/abseil/abseil-cpp/releases/tag/20250512.2
---
 pkgs/by-name/ab/abseil-cpp_202505/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ab/abseil-cpp_202505/package.nix b/pkgs/by-name/ab/abseil-cpp_202505/package.nix
index c1884d4a953d..cb354cd50a3d 100644
--- a/pkgs/by-name/ab/abseil-cpp_202505/package.nix
+++ b/pkgs/by-name/ab/abseil-cpp_202505/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "abseil-cpp";
-  version = "20250512.1";
+  version = "20250512.2";
 
   src = fetchFromGitHub {
     owner = "abseil";
     repo = "abseil-cpp";
     tag = finalAttrs.version;
-    hash = "sha256-eB7OqTO9Vwts9nYQ/Mdq0Ds4T1KgmmpYdzU09VPWOhk=";
+    hash = "sha256-NMdCALDFGGNNGyN17nwpRYBh/hoQoU7YMk66YDJndxQ=";
   };
 
   cmakeFlags = [
