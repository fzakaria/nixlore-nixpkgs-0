From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chirpstack-api: 3.12.4 -> 3.12.5
Date: Sat, 30 Aug 2025 13:57:38 +0000
Message-ID: <438627.patch.2ec00b143f4f@nixpkgs.nixlore.dev>
In-Reply-To: <438627@nixpkgs.nixlore.dev>
References: <438627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438627/commits/2ec00b143f4febf5c4356c52080bd4ecb69254f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chirpstack-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/chirpstack-api/default.nix b/pkgs/development/python-modules/chirpstack-api/default.nix
index 1d8cd789b3e1..6bb2751a9c5b 100644
--- a/pkgs/development/python-modules/chirpstack-api/default.nix
+++ b/pkgs/development/python-modules/chirpstack-api/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "chirpstack-api";
-  version = "3.12.4";
+  version = "3.12.5";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "brocaar";
     repo = "chirpstack-api";
     rev = "v${version}";
-    hash = "sha256-69encHMk0eXE2Av87ysKvxoiXog5o68qCUlOx/lgHFU=";
+    hash = "sha256-TDwvUNnGAbt10lLg6U7q+JMg7uu8TLySYqNyt/uk8UY=";
   };
 
   sourceRoot = "${src.name}/python/src";
