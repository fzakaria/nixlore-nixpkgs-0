From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.hatasmota: remove diabled
Date: Sat, 12 Sep 2026 10:07:47 +0000
Message-ID: <562545.patch.00150e587206@nixpkgs.nixlore.dev>
In-Reply-To: <562545@nixpkgs.nixlore.dev>
References: <562545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562545/commits/00150e5872060aacadc5a630f000e6dfa3e65c07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hatasmota/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/hatasmota/default.nix b/pkgs/development/python-modules/hatasmota/default.nix
index 177833b350ab..9847a1197dad 100644
--- a/pkgs/development/python-modules/hatasmota/default.nix
+++ b/pkgs/development/python-modules/hatasmota/default.nix
@@ -4,7 +4,6 @@
   attrs,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   setuptools,
   voluptuous,
 }:
@@ -14,8 +13,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.10.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.13";
-
   src = fetchFromGitHub {
     owner = "emontnemery";
     repo = "hatasmota";
