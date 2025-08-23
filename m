From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.extractcode-libarchive: 21.5.31 -> 1.0.1
Date: Sat, 23 Aug 2025 11:16:25 +0000
Message-ID: <436169.patch.8002aa1369a7@nixpkgs.nixlore.dev>
In-Reply-To: <436169@nixpkgs.nixlore.dev>
References: <436169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436169/commits/8002aa1369a783d2456d4bd0c6bbaafde7bbbf2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/extractcode/libarchive.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/extractcode/libarchive.nix b/pkgs/development/python-modules/extractcode/libarchive.nix
index 1054a42423e9..a3fb4f6378fe 100644
--- a/pkgs/development/python-modules/extractcode/libarchive.nix
+++ b/pkgs/development/python-modules/extractcode/libarchive.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "extractcode-libarchive";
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
 
   sourceRoot = "${src.name}/builtins/extractcode_libarchive-linux";
