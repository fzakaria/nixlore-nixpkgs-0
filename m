From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaitai-struct-compiler: 0.10 -> 0.11
Date: Mon, 08 Sep 2025 02:02:19 +0000
Message-ID: <441088.patch.a690de3dde44@nixpkgs.nixlore.dev>
In-Reply-To: <441088@nixpkgs.nixlore.dev>
References: <441088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441088/commits/a690de3dde44735f05452aab3af48c369986ff22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaitai-struct-compiler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kaitai-struct-compiler/package.nix b/pkgs/by-name/ka/kaitai-struct-compiler/package.nix
index 7dcb250f2b40..316a5d699121 100644
--- a/pkgs/by-name/ka/kaitai-struct-compiler/package.nix
+++ b/pkgs/by-name/ka/kaitai-struct-compiler/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "kaitai-struct-compiler";
-  version = "0.10";
+  version = "0.11";
 
   src = fetchzip {
     url = "https://github.com/kaitai-io/kaitai_struct_compiler/releases/download/${version}/kaitai-struct-compiler-${version}.zip";
-    sha256 = "sha256-oY1OiEq619kLmQPMRQ4sjuBnTXgJ2WfvsEj1JrxUGPA=";
+    sha256 = "sha256-j9TEilijqgIiD0GbJfGKkU1FLio9aTopIi1v8QT1b+A=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
