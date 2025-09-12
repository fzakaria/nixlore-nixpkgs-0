From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python313Packages.app-model: remove disabled
Date: Fri, 12 Sep 2025 18:10:14 +0000
Message-ID: <442433.patch.250a6d13569b@nixpkgs.nixlore.dev>
In-Reply-To: <442433@nixpkgs.nixlore.dev>
References: <442433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442433/commits/250a6d13569b595868a9e78a26bec9c9f844baf6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/app-model/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/app-model/default.nix b/pkgs/development/python-modules/app-model/default.nix
index 48acc0b9df0b..d67e1e881ce5 100644
--- a/pkgs/development/python-modules/app-model/default.nix
+++ b/pkgs/development/python-modules/app-model/default.nix
@@ -9,7 +9,6 @@
   pydantic,
   pydantic-compat,
   pytestCheckHook,
-  pythonOlder,
   typing-extensions,
 }:
 
@@ -18,8 +17,6 @@ buildPythonPackage rec {
   version = "0.5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "pyapp-kit";
     repo = "app-model";
