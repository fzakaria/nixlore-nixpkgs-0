From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyrad: 2.4-unstable-2024-07-24 -> 2.4-unstable-2025-12-02
Date: Sat, 06 Dec 2025 00:29:30 +0000
Message-ID: <468275.patch.bb4ff9c43426@nixpkgs.nixlore.dev>
In-Reply-To: <468275@nixpkgs.nixlore.dev>
References: <468275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468275/commits/bb4ff9c4342609fae4e8cdb6f4688c51a3553efc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrad/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyrad/default.nix b/pkgs/development/python-modules/pyrad/default.nix
index 33ac5586b71a..a17339abd7cd 100644
--- a/pkgs/development/python-modules/pyrad/default.nix
+++ b/pkgs/development/python-modules/pyrad/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage {
   pname = "pyrad";
-  version = "2.4-unstable-2024-07-24";
+  version = "2.4-unstable-2025-12-02";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyradius";
     repo = "pyrad";
-    rev = "f42a57cb0e80de42949810057d36df7c4a6b5146";
-    hash = "sha256-5SPVeBL1oMZ/XXgKch2Hbk6BRU24HlVl4oXZ2agF1h8=";
+    rev = "56649fc522faeb4bc105ac6d0f95b080e97c89aa";
+    hash = "sha256-F+6ejSvIJDcLLb1o3m6r1es/PObB8H6eeSkAETJaftc=";
   };
 
   postPatch = ''
