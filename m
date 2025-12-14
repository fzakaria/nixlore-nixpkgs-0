From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.qdrant-client: remove disabled
Date: Sun, 14 Dec 2025 06:57:35 +0000
Message-ID: <470639.patch.1250c487ee4c@nixpkgs.nixlore.dev>
In-Reply-To: <470639@nixpkgs.nixlore.dev>
References: <470639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470639/commits/1250c487ee4c51c782f3650e917d2682a89ce51e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qdrant-client/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/qdrant-client/default.nix b/pkgs/development/python-modules/qdrant-client/default.nix
index cd75fa01166e..a90cfeb26ef3 100644
--- a/pkgs/development/python-modules/qdrant-client/default.nix
+++ b/pkgs/development/python-modules/qdrant-client/default.nix
@@ -12,7 +12,6 @@
   pydantic,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   urllib3,
 }:
 
@@ -21,8 +20,6 @@ buildPythonPackage rec {
   version = "1.16.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "qdrant";
     repo = "qdrant-client";
