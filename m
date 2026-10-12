From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.solaredged: remove disabled
Date: Mon, 12 Oct 2026 02:10:38 +0000
Message-ID: <573048.patch.80c0c53a6f80@nixpkgs.nixlore.dev>
In-Reply-To: <573048@nixpkgs.nixlore.dev>
References: <573048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573048/commits/80c0c53a6f8083f2e6335fbccf48b16a081481b5
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed pythonOlder dependency and disabled condition for version 3.12.
---
 pkgs/development/python-modules/solaredged/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/solaredged/default.nix b/pkgs/development/python-modules/solaredged/default.nix
index a011be97c1a1..789ec670e9c3 100644
--- a/pkgs/development/python-modules/solaredged/default.nix
+++ b/pkgs/development/python-modules/solaredged/default.nix
@@ -8,7 +8,6 @@
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   rich,
   syrupy,
   textual,
@@ -21,8 +20,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "frenck";
     repo = "python-solaredged";
