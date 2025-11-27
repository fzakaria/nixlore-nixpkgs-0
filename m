From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.yte: remove disabled
Date: Thu, 27 Nov 2025 10:28:41 +0000
Message-ID: <465557.patch.9f34476a7a2d@nixpkgs.nixlore.dev>
In-Reply-To: <465557@nixpkgs.nixlore.dev>
References: <465557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465557/commits/9f34476a7a2d5da73653577ad7b480bdc9898086
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yte/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/yte/default.nix b/pkgs/development/python-modules/yte/default.nix
index ef7a7961732d..ac947c9e8dcf 100644
--- a/pkgs/development/python-modules/yte/default.nix
+++ b/pkgs/development/python-modules/yte/default.nix
@@ -6,7 +6,6 @@
   fetchFromGitHub,
   numpy,
   pytestCheckHook,
-  pythonOlder,
   pyyaml,
   uv-build,
 }:
@@ -16,8 +15,6 @@ buildPythonPackage rec {
   version = "1.9.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "koesterlab";
     repo = "yte";
