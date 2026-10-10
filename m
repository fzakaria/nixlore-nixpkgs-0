From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.hepunits: add pythonImportsCheck
Date: Sat, 10 Oct 2026 10:49:30 +0000
Message-ID: <572449.patch.27c02fa04aba@nixpkgs.nixlore.dev>
In-Reply-To: <572449@nixpkgs.nixlore.dev>
References: <572449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572449/commits/27c02fa04aba22ef9d116677136b4ed0d8864e04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hepunits/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/hepunits/default.nix b/pkgs/development/python-modules/hepunits/default.nix
index b2ba1e70516f..972dcc7291d7 100644
--- a/pkgs/development/python-modules/hepunits/default.nix
+++ b/pkgs/development/python-modules/hepunits/default.nix
@@ -28,6 +28,8 @@ buildPythonPackage (finalAttrs: {
     pint
   ];
 
+  pythonImportsCheck = [ "hepunits" ];
+
   meta = {
     description = "Units and constants in the HEP system of units";
     homepage = "https://github.com/scikit-hep/hepunits";
