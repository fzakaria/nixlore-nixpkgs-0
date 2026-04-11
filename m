From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.zwave-js-server-python: remove pythonOlder
Date: Sat, 11 Apr 2026 11:05:44 +0000
Message-ID: <508936.patch.844264fe24ee@nixpkgs.nixlore.dev>
In-Reply-To: <508936@nixpkgs.nixlore.dev>
References: <508936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508936/commits/844264fe24ee7774afbd766fd7157e55f8a82b7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the pythonOlder dependency and its usage.
---
 .../python-modules/zwave-js-server-python/default.nix          | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/zwave-js-server-python/default.nix b/pkgs/development/python-modules/zwave-js-server-python/default.nix
index 8a6a8f65d16b..0b15ca95ec49 100644
--- a/pkgs/development/python-modules/zwave-js-server-python/default.nix
+++ b/pkgs/development/python-modules/zwave-js-server-python/default.nix
@@ -6,7 +6,6 @@
   pydantic,
   pytest-aiohttp,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
 }:
 
@@ -15,8 +14,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.69.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "zwave-js-server-python";
