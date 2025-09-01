From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyipv8: 3.0.2197-unstable-2025-07-29 -> 3.0
Date: Mon, 01 Sep 2025 02:37:17 +0000
Message-ID: <439047.patch.05d125621f0c@nixpkgs.nixlore.dev>
In-Reply-To: <439047@nixpkgs.nixlore.dev>
References: <439047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439047/commits/05d125621f0cf0c9a3a3800aef757d6e202409fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyipv8/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyipv8/default.nix b/pkgs/development/python-modules/pyipv8/default.nix
index 55e65a97679a..cba799678f8d 100644
--- a/pkgs/development/python-modules/pyipv8/default.nix
+++ b/pkgs/development/python-modules/pyipv8/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "pyipv8";
-  version = "3.0.2197-unstable-2025-07-29";
+  version = "3.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
