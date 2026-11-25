From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ohme: 1.9.2 -> 1.9.3
Date: Wed, 25 Nov 2026 14:23:05 +0000
Message-ID: <593094.patch.ec70f3823fb5@nixpkgs.nixlore.dev>
In-Reply-To: <593094@nixpkgs.nixlore.dev>
References: <593094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593094/commits/ec70f3823fb535ee3837d88d5d6f483a4bad789b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ohme/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ohme/default.nix b/pkgs/development/python-modules/ohme/default.nix
index c105355b6fe4..82fe5c63f253 100644
--- a/pkgs/development/python-modules/ohme/default.nix
+++ b/pkgs/development/python-modules/ohme/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ohme";
-  version = "1.9.2";
+  version = "1.9.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dan-r";
     repo = "ohmepy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CW8xJmtmvV4KkOghwTr/DEkQv8s48AK4xPfeOh1/pHw=";
+    hash = "sha256-uLEsE/Toe69Ncv9cl++oW62wxkN/ZHiDzJ5YyMX5ImQ=";
   };
 
   build-system = [ setuptools ];
