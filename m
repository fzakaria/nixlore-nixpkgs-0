From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tensor: fix version
Date: Sun, 26 Jul 2026 01:16:17 +0000
Message-ID: <545816.patch.c61decfbb99c@nixpkgs.nixlore.dev>
In-Reply-To: <545816@nixpkgs.nixlore.dev>
References: <545816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545816/commits/c61decfbb99cdce88fdf580a821cc805d10992df
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tensor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tensor/package.nix b/pkgs/by-name/te/tensor/package.nix
index 58554d914b34..3ffba6c2dce0 100644
--- a/pkgs/by-name/te/tensor/package.nix
+++ b/pkgs/by-name/te/tensor/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tensor";
-  version = "unstable-2017-02-21";
+  version = "0.3-unstable-2017-02-21";
 
   src = fetchFromGitHub {
     owner = "davidar";
