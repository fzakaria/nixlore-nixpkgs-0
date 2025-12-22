From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.yolink-api: remove disabled
Date: Mon, 22 Dec 2025 11:48:27 +0000
Message-ID: <473258.patch.d3e230edcfed@nixpkgs.nixlore.dev>
In-Reply-To: <473258@nixpkgs.nixlore.dev>
References: <473258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473258/commits/d3e230edcfed7e7d42326f3e50cb1dc93faac869
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yolink-api/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/yolink-api/default.nix b/pkgs/development/python-modules/yolink-api/default.nix
index 09d0a524d983..bc0c96164e2d 100644
--- a/pkgs/development/python-modules/yolink-api/default.nix
+++ b/pkgs/development/python-modules/yolink-api/default.nix
@@ -5,7 +5,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   pydantic,
-  pythonOlder,
   setuptools,
   tenacity,
 }:
@@ -15,8 +14,6 @@ buildPythonPackage rec {
   version = "0.5.9";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "YoSmart-Inc";
     repo = "yolink-api";
