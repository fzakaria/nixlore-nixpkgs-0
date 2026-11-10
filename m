From: "Jaiden Douglas" <contact@ja1den.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] include-what-you-use: 0.26 -> 0.27
Date: Tue, 10 Nov 2026 00:12:15 +0000
Message-ID: <585795.patch.c77fb5b55ab3@nixpkgs.nixlore.dev>
In-Reply-To: <585795@nixpkgs.nixlore.dev>
References: <585795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585795/commits/c77fb5b55ab399bfc8c2e73220890594b307cb28
X-GitHub-Login: ja1den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/include-what-you-use/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/in/include-what-you-use/package.nix b/pkgs/by-name/in/include-what-you-use/package.nix
index 959ccc7d3723..26b8fe981ab6 100644
--- a/pkgs/by-name/in/include-what-you-use/package.nix
+++ b/pkgs/by-name/in/include-what-you-use/package.nix
@@ -3,23 +3,23 @@
   stdenv,
   fetchurl,
   cmake,
-  llvmPackages_22,
+  llvmPackages_23,
   python3,
 }:
 
 let
-  llvmPackages = llvmPackages_22;
+  llvmPackages = llvmPackages_23;
 in
 
 stdenv.mkDerivation rec {
   pname = "include-what-you-use";
-  # Make sure to bump `llvmPackages` in "pkgs/top-level/all-packages.nix" to the supported version:
+  # make sure to bump `llvmPackages` to the supported version:
   # https://github.com/include-what-you-use/include-what-you-use?tab=readme-ov-file#clang-compatibility
-  version = "0.26";
+  version = "0.27";
 
   src = fetchurl {
     url = "${meta.homepage}/downloads/${pname}-${version}.src.tar.gz";
-    hash = "sha256-UkfAyaWd+dFOiqdAj/7EE0xqSu8S9ZCSkRH7/qyTCgg=";
+    hash = "sha256-9oce7qfcl0HNAKrlRtdRSr6EuRyj0fCW8VCV5qwUh18=";
   };
 
   postPatch = ''
