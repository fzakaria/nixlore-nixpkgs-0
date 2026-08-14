From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.weatherflow4py: 1.5.8 -> 1.5.10
Date: Fri, 14 Aug 2026 08:21:29 +0000
Message-ID: <552584.patch.00fde698bc63@nixpkgs.nixlore.dev>
In-Reply-To: <552584@nixpkgs.nixlore.dev>
References: <552584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552584/commits/00fde698bc63b4c9b8e2df0e3c1914b8c3739cc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/weatherflow4py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/weatherflow4py/default.nix b/pkgs/development/python-modules/weatherflow4py/default.nix
index 44863fb8d93e..31cb92031a7b 100644
--- a/pkgs/development/python-modules/weatherflow4py/default.nix
+++ b/pkgs/development/python-modules/weatherflow4py/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "weatherflow4py";
-  version = "1.5.8";
+  version = "1.5.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jeeftor";
     repo = "weatherflow4py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8uGdgNWjUPOtR3lLt6VhWZSH/wcATlL8l1ILPm8d5jQ=";
+    hash = "sha256-QpZgy7mKx6bmHu+0fLSMxqRCAkU/M+Fg2eC9KPQTSQA=";
   };
 
   build-system = [ hatchling ];
