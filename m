From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.niquests: 3.15.2 -> 3.16.1
Date: Sun, 28 Dec 2025 21:54:33 +0000
Message-ID: <474895.patch.4677d8463426@nixpkgs.nixlore.dev>
In-Reply-To: <474895@nixpkgs.nixlore.dev>
References: <474895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474895/commits/4677d84634260bb21cb7c138f92d4b87228acc1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/niquests/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/niquests/default.nix b/pkgs/development/python-modules/niquests/default.nix
index e9e52639cd98..d6166512aac3 100644
--- a/pkgs/development/python-modules/niquests/default.nix
+++ b/pkgs/development/python-modules/niquests/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "niquests";
-  version = "3.15.2";
+  version = "3.16.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "niquests";
     tag = "v${version}";
-    hash = "sha256-QRVefE/85k6fT0zhAzX4wFB79ANf7LUshWsbi+fpSgk=";
+    hash = "sha256-SfHjzkVgoxLhqzFmR1PiPUHHrHgyHlFUfF0VPv6Ed3Y=";
   };
 
   build-system = [ hatchling ];
