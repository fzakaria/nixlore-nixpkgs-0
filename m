From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.extractcode-7z: 21.5.31 -> 1.0.1
Date: Mon, 25 Aug 2025 14:27:03 +0000
Message-ID: <436792.patch.1d56983cc12f@nixpkgs.nixlore.dev>
In-Reply-To: <436792@nixpkgs.nixlore.dev>
References: <436792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436792/commits/1d56983cc12ffca3f9b410338ca281544e29227b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/extractcode/7z.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/extractcode/7z.nix b/pkgs/development/python-modules/extractcode/7z.nix
index e9e92e0564c8..54c5ccf17ac4 100644
--- a/pkgs/development/python-modules/extractcode/7z.nix
+++ b/pkgs/development/python-modules/extractcode/7z.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "extractcode-7z";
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
 
   sourceRoot = "${src.name}/builtins/extractcode_7z-linux";
