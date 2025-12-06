From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.quart-schema: 0.22.0 -> 0.23.0
Date: Sat, 06 Dec 2025 17:58:47 +0000
Message-ID: <468485.patch.c786b50df2c1@nixpkgs.nixlore.dev>
In-Reply-To: <468485@nixpkgs.nixlore.dev>
References: <468485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468485/commits/c786b50df2c1a1ab20cf84d782f8977587819dc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quart-schema/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/quart-schema/default.nix b/pkgs/development/python-modules/quart-schema/default.nix
index b81d59f41a79..211a3dc14626 100644
--- a/pkgs/development/python-modules/quart-schema/default.nix
+++ b/pkgs/development/python-modules/quart-schema/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "quart-schema";
-  version = "0.22.0";
+  version = "0.23.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pgjones";
     repo = "quart-schema";
     tag = version;
-    hash = "sha256-saKV8iasc9ZynmUQI4bAYS9h8nGXgXR0Vm5oIDHedB4=";
+    hash = "sha256-xrCQNGxX9CC1fOy3CT40Sdvsd94KgE1k8B5UgIWZ8kY=";
   };
 
   build-system = [ pdm-backend ];
