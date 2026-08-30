From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.midea-local: add pythonImportsCheck
Date: Sun, 30 Aug 2026 07:16:31 +0000
Message-ID: <557922.patch.3fb5f408e0c5@nixpkgs.nixlore.dev>
In-Reply-To: <557922@nixpkgs.nixlore.dev>
References: <557922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557922/commits/3fb5f408e0c5cc81334c9f2ba7fc539d233af691
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/midea-local/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/midea-local/default.nix b/pkgs/development/python-modules/midea-local/default.nix
index 490a56ff1452..ae76c098b80d 100644
--- a/pkgs/development/python-modules/midea-local/default.nix
+++ b/pkgs/development/python-modules/midea-local/default.nix
@@ -40,6 +40,8 @@ buildPythonPackage rec {
     platformdirs
   ];
 
+  pythonImportsCheck = [ "midealocal" ];
+
   meta = {
     description = "Control your Midea M-Smart appliances via local area network";
     homepage = "https://github.com/midea-lan/midea-local";
