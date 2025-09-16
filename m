From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyenchant: 3.2.2 -> 3.3.0
Date: Tue, 16 Sep 2025 14:23:19 +0000
Message-ID: <443450.patch.af3ddfa2b427@nixpkgs.nixlore.dev>
In-Reply-To: <443450@nixpkgs.nixlore.dev>
References: <443450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443450/commits/af3ddfa2b42730c153e1ea1d39b9ce0ec5a8d22e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyenchant/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyenchant/default.nix b/pkgs/development/python-modules/pyenchant/default.nix
index 220880931c40..a5c440beb9eb 100644
--- a/pkgs/development/python-modules/pyenchant/default.nix
+++ b/pkgs/development/python-modules/pyenchant/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "pyenchant";
-  version = "3.2.2";
+  version = "3.3.0";
   format = "setuptools";
   disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1cf830c6614362a78aab78d50eaf7c6c93831369c52e1bb64ffae1df0341e637";
+    sha256 = "sha256-glKIJGtd68lDb5GWdlCXTvDVY2RYUCYZ4yLEdvEoOJE=";
   };
 
   propagatedBuildInputs = [ enchant2 ];
