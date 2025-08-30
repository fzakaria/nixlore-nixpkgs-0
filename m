From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensorboardx: 2.6.2 -> 2.6.2.2
Date: Sat, 30 Aug 2025 09:17:15 +0000
Message-ID: <438557.patch.c19ef78e5e41@nixpkgs.nixlore.dev>
In-Reply-To: <438557@nixpkgs.nixlore.dev>
References: <438557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438557/commits/c19ef78e5e41ae1f3db32928c3ac41c646daf85f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorboardx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensorboardx/default.nix b/pkgs/development/python-modules/tensorboardx/default.nix
index 866274409db8..e9dcad060b5e 100644
--- a/pkgs/development/python-modules/tensorboardx/default.nix
+++ b/pkgs/development/python-modules/tensorboardx/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "tensorboardx";
-  version = "2.6.2";
+  version = "2.6.2.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "lanpa";
     repo = "tensorboardX";
     tag = "v${version}";
-    hash = "sha256-m7RLDOMuRNLacnIudptBGjhcTlMk8+v/onz6Amqxb90=";
+    hash = "sha256-4eMkjya0B+r/DMQobeFJCfYHwnTOWrb+aNkkW2XvoqY=";
   };
 
   nativeBuildInputs = [
