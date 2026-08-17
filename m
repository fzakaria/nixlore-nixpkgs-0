From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyopensprinkler: 0.7.19 -> 0.7.21
Date: Mon, 17 Aug 2026 07:44:57 +0000
Message-ID: <553561.patch.3ae085f90dfc@nixpkgs.nixlore.dev>
In-Reply-To: <553561@nixpkgs.nixlore.dev>
References: <553561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553561/commits/3ae085f90dfcbf2704dfb6822b0d373b11bb81c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopensprinkler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopensprinkler/default.nix b/pkgs/development/python-modules/pyopensprinkler/default.nix
index 3be77c1dcfce..e3cbd0034f02 100644
--- a/pkgs/development/python-modules/pyopensprinkler/default.nix
+++ b/pkgs/development/python-modules/pyopensprinkler/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyopensprinkler";
-  version = "0.7.19";
+  version = "0.7.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vinteo";
     repo = "py-opensprinkler";
     rev = version;
-    hash = "sha256-1WbGHn2GyZPqnCVdcqPCorGdTQvLyRK4cw6sobhawJ0=";
+    hash = "sha256-4lG7Vl6/eXuIddYPTus6l3C/P2mqpjDhW5nZHnURls8=";
   };
 
   build-system = [ setuptools ];
