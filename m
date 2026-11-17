From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.aiowebostv: 1.0.2 -> 1.1.0
Date: Tue, 17 Nov 2026 16:40:21 +0000
Message-ID: <589577.patch.65b3ecf2b60b@nixpkgs.nixlore.dev>
In-Reply-To: <589577@nixpkgs.nixlore.dev>
References: <589577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589577/commits/65b3ecf2b60b21702dd400524be68a2070dcef15
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant-libs/aiowebostv/releases/tag/v1.1.0
---
 pkgs/development/python-modules/aiowebostv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiowebostv/default.nix b/pkgs/development/python-modules/aiowebostv/default.nix
index 59caefb14b40..31b03485fbc7 100644
--- a/pkgs/development/python-modules/aiowebostv/default.nix
+++ b/pkgs/development/python-modules/aiowebostv/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "aiowebostv";
-  version = "1.0.2";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aiowebostv";
     tag = "v${version}";
-    hash = "sha256-0DaKK7Y9iTiwno1+GNh2dmHuNSywBcvSN1b0KiFXsps=";
+    hash = "sha256-FKLBpvKq39GAh0+bZgF5bj/KaqAsETxoLv5NfP69Twk=";
   };
 
   postPatch = ''
