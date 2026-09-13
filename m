From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.safety-schemas: 0.0.20 -> 0.0.21
Date: Sun, 13 Sep 2026 01:24:36 +0000
Message-ID: <562733.patch.e257d0ff8a69@nixpkgs.nixlore.dev>
In-Reply-To: <562733@nixpkgs.nixlore.dev>
References: <562733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562733/commits/e257d0ff8a69952e1329310c45595fa3a80cd329
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/safety-schemas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/safety-schemas/default.nix b/pkgs/development/python-modules/safety-schemas/default.nix
index d77d8ef51896..2643574b565a 100644
--- a/pkgs/development/python-modules/safety-schemas/default.nix
+++ b/pkgs/development/python-modules/safety-schemas/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "safety-schemas";
-  version = "0.0.20";
+  version = "0.0.21";
   pyproject = true;
 
   src = fetchPypi {
     pname = "safety_schemas";
     inherit (finalAttrs) version;
-    hash = "sha256-D9FHrnxlyLucCGEo9VHuhPrzEUALYQmmTkyiQSCw5WM=";
+    hash = "sha256-BrbSiUZK0VHDrbnoMe6jH5oigNC5vNN1A9uw0D00JfI=";
   };
 
   postPatch = ''
