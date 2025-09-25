From: =?utf-8?q?Tom_H=C3=BCttmann?= <tom.huettmann@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftlint: 0.59.0 -> 0.61.0
Date: Thu, 25 Sep 2025 14:20:30 +0000
Message-ID: <446048.patch.66ca1e6af8a3@nixpkgs.nixlore.dev>
In-Reply-To: <446048@nixpkgs.nixlore.dev>
References: <446048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446048/commits/66ca1e6af8a3b70efb9ecc5f310c262bf16cfc4b
X-GitHub-Login: tomhuettmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swiftlint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swiftlint/package.nix b/pkgs/by-name/sw/swiftlint/package.nix
index 9a891c95aa53..99c0f63474ae 100644
--- a/pkgs/by-name/sw/swiftlint/package.nix
+++ b/pkgs/by-name/sw/swiftlint/package.nix
@@ -8,11 +8,11 @@
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "swiftlint";
-  version = "0.59.0";
+  version = "0.61.0";
 
   src = fetchurl {
     url = "https://github.com/realm/SwiftLint/releases/download/${version}/portable_swiftlint.zip";
-    hash = "sha256-rsGt9hy2EklZEA7eQ/Tp9eztVLVlVn9LMPTeZz9fQYA=";
+    hash = "sha256-I0LzeEMHoCEX4Y90X801DGrMbKsOUhwMDgHDKlOjsnQ=";
   };
 
   dontPatch = true;
