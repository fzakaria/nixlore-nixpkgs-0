From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aggdraw: 1.3.19 -> 1.4.1
Date: Fri, 05 Dec 2025 22:13:15 +0000
Message-ID: <468242.patch.8a9d84bac701@nixpkgs.nixlore.dev>
In-Reply-To: <468242@nixpkgs.nixlore.dev>
References: <468242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468242/commits/8a9d84bac701b352a5f1151b23163515704c5be4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aggdraw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aggdraw/default.nix b/pkgs/development/python-modules/aggdraw/default.nix
index 4830eb75481c..0bf6cfbe6458 100644
--- a/pkgs/development/python-modules/aggdraw/default.nix
+++ b/pkgs/development/python-modules/aggdraw/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "aggdraw";
-  version = "1.3.19";
+  version = "1.4.1";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "pytroll";
     repo = "aggdraw";
     rev = "v${version}";
-    hash = "sha256-J9+mxlUxOoRBFdz+p8me2T93jaov5rNvKbAZ2YX/VhA=";
+    hash = "sha256-rBasRGdlM6/NsUd8+KsgHoZMsWhAhneSWjTeZ/QQZZ8=";
   };
 
   nativeBuildInputs = [
