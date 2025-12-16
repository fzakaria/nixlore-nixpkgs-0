From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pyahocorasick: modernize
Date: Tue, 16 Dec 2025 04:03:16 +0000
Message-ID: <471242.patch.0215319d86c3@nixpkgs.nixlore.dev>
In-Reply-To: <471242@nixpkgs.nixlore.dev>
References: <471242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471242/commits/0215319d86c36b1a0bfac7fde603af7fcd840092
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyahocorasick/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyahocorasick/default.nix b/pkgs/development/python-modules/pyahocorasick/default.nix
index 290a69188c4a..c1b2c92fdeda 100644
--- a/pkgs/development/python-modules/pyahocorasick/default.nix
+++ b/pkgs/development/python-modules/pyahocorasick/default.nix
@@ -9,7 +9,7 @@
 buildPythonPackage rec {
   pname = "pyahocorasick";
   version = "2.3.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "WojciechMula";
