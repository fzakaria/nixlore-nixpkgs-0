From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ebooklib: 0.20 -> 0.21
Date: Wed, 04 Nov 2026 04:15:22 +0000
Message-ID: <582982.patch.40e3d16087e6@nixpkgs.nixlore.dev>
In-Reply-To: <582982@nixpkgs.nixlore.dev>
References: <582982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582982/commits/40e3d16087e61c1da624f309a6fad0e8ea47e9dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ebooklib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ebooklib/default.nix b/pkgs/development/python-modules/ebooklib/default.nix
index 5787ecad9388..c11f2eca1d0b 100644
--- a/pkgs/development/python-modules/ebooklib/default.nix
+++ b/pkgs/development/python-modules/ebooklib/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "ebooklib";
-  version = "0.20";
+  version = "0.21";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "aerkalov";
     repo = "ebooklib";
     tag = "v${version}";
-    hash = "sha256-XrciVPaVU8tKhgNMJdN4uwGJT36iccyF8QMj/shSahw=";
+    hash = "sha256-jRieIOB1FBBzz4JNvXZE1GepJv+ZFzzD7pGLAsdeIl8=";
   };
 
   propagatedBuildInputs = [
