From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rcssmin: 1.2.2 -> 1.3.0
Date: Sat, 17 Oct 2026 01:59:34 +0000
Message-ID: <575082.patch.e7a43c0e4365@nixpkgs.nixlore.dev>
In-Reply-To: <575082@nixpkgs.nixlore.dev>
References: <575082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575082/commits/e7a43c0e436581d1dc118e78cab0efbe887d53e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rcssmin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rcssmin/default.nix b/pkgs/development/python-modules/rcssmin/default.nix
index d635e13706f4..1a0c62f7e059 100644
--- a/pkgs/development/python-modules/rcssmin/default.nix
+++ b/pkgs/development/python-modules/rcssmin/default.nix
@@ -6,12 +6,12 @@
 
 buildPythonPackage rec {
   pname = "rcssmin";
-  version = "1.2.2";
+  version = "1.3.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-gGmG6vdBRUXtwoodKVI+lWDknhUf9KM32dHwJx1uHMQ=";
+    hash = "sha256-/xWjiQ6zUPGqnsNJmPkUxOL7E/lJSW98JegHV4KBrc8=";
   };
 
   # The package does not ship tests, and the setup machinery confuses
