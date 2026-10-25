From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vl-convert-python: use system zstd
Date: Sun, 25 Oct 2026 15:05:44 +0000
Message-ID: <578848.patch.3dbf5912ee5f@nixpkgs.nixlore.dev>
In-Reply-To: <578848@nixpkgs.nixlore.dev>
References: <578848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578848/commits/3dbf5912ee5fca329d4ca2f61ade3bc84f76a509
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.2-sol)
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 694a431febfc..7c3740383c0e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22729,7 +22729,7 @@ self: super: with self; {
   vizaio = callPackage ../development/python-modules/vizaio { };
 
   vl-convert-python = callPackage ../development/python-modules/vl-convert-python {
-    inherit (pkgs) protobuf;
+    inherit (pkgs) protobuf zstd;
   };
 
   vllm = callPackage ../development/python-modules/vllm { inherit (pkgs) zstd; };
