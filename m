From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.midea-local: add pythonImportsCheck
Date: Thu, 25 Jun 2026 10:56:39 +0000
Message-ID: <535245.patch.d3728a130505@nixpkgs.nixlore.dev>
In-Reply-To: <535245@nixpkgs.nixlore.dev>
References: <535245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535245/commits/d3728a1305057936d4ea028a76cf327c6b5027aa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/midea-local/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/midea-local/default.nix b/pkgs/development/python-modules/midea-local/default.nix
index 90cf3ca72adc..8d0162e0d8ed 100644
--- a/pkgs/development/python-modules/midea-local/default.nix
+++ b/pkgs/development/python-modules/midea-local/default.nix
@@ -40,6 +40,8 @@ buildPythonPackage (finalAttrs: {
     platformdirs
   ];
 
+  pythonImportsCheck = [ "midealocal" ];
+
   meta = {
     description = "Control your Midea M-Smart appliances via local area network";
     homepage = "https://github.com/midea-lan/midea-local";
