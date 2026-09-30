From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pylamarzocco: enable darwin support
Date: Wed, 30 Sep 2026 10:48:31 +0000
Message-ID: <568582.patch.0cbcfd46e62a@nixpkgs.nixlore.dev>
In-Reply-To: <568582@nixpkgs.nixlore.dev>
References: <568582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568582/commits/0cbcfd46e62a750bcdb05b1665cee871da8f57f1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylamarzocco/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pylamarzocco/default.nix b/pkgs/development/python-modules/pylamarzocco/default.nix
index 03f0ccfce033..8d938b10064f 100644
--- a/pkgs/development/python-modules/pylamarzocco/default.nix
+++ b/pkgs/development/python-modules/pylamarzocco/default.nix
@@ -47,6 +47,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "pylamarzocco" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Library to interface with La Marzocco's cloud";
     homepage = "https://github.com/zweckj/pylamarzocco";
