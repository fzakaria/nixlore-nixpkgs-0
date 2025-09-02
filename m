From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typecode-libmagic: 21.5.31 -> 1.0.1
Date: Tue, 02 Sep 2025 05:57:09 +0000
Message-ID: <439430.patch.85d01de62752@nixpkgs.nixlore.dev>
In-Reply-To: <439430@nixpkgs.nixlore.dev>
References: <439430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439430/commits/85d01de62752485e29fb481572b705ca8572272d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typecode/libmagic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/typecode/libmagic.nix b/pkgs/development/python-modules/typecode/libmagic.nix
index 170cf39df85a..a004e366b231 100644
--- a/pkgs/development/python-modules/typecode/libmagic.nix
+++ b/pkgs/development/python-modules/typecode/libmagic.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage rec {
   pname = "typecode-libmagic";
-  version = "21.5.31";
+  version = "1.0.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "aboutcode-org";
     repo = "scancode-plugins";
     tag = "v${version}";
-    hash = "sha256-nGgFjp1N1IM/Sm4xLJw5WiZncc369/LqNcwFJBS1EQs=";
+    hash = "sha256-5Wp2/yst+CscTYvVhlHu6pXjCHL4A4zYrciFly9+dFQ=";
   };
 
   sourceRoot = "${src.name}/builtins/typecode_libmagic-linux";
