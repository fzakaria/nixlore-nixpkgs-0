From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.elasticsearch8: remove disabled
Date: Tue, 28 Oct 2025 17:09:48 +0000
Message-ID: <456500.patch.586ab09c1268@nixpkgs.nixlore.dev>
In-Reply-To: <456500@nixpkgs.nixlore.dev>
References: <456500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456500/commits/586ab09c1268c78ae940530b20068d80e150f764
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed dependency on pythonOlder for version 3.7.
---
 pkgs/development/python-modules/elasticsearch8/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/elasticsearch8/default.nix b/pkgs/development/python-modules/elasticsearch8/default.nix
index d3564f9665b2..0c2f7dc3a65a 100644
--- a/pkgs/development/python-modules/elasticsearch8/default.nix
+++ b/pkgs/development/python-modules/elasticsearch8/default.nix
@@ -7,7 +7,6 @@
   hatchling,
   orjson,
   python-dateutil,
-  pythonOlder,
   requests,
   typing-extensions,
 }:
@@ -17,8 +16,6 @@ buildPythonPackage rec {
   version = "8.19.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-lDfI5RI8JgtZdmGDv9kVIGdyVChJtpf3inlEbsiQqA4=";
