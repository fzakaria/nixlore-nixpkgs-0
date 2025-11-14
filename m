From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.google-nest-sdm: remove disabled
Date: Fri, 14 Nov 2025 17:09:50 +0000
Message-ID: <461642.patch.615de702fd79@nixpkgs.nixlore.dev>
In-Reply-To: <461642@nixpkgs.nixlore.dev>
References: <461642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461642/commits/615de702fd791ff8c71a95d00ef91a30c0e533c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-nest-sdm/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/google-nest-sdm/default.nix b/pkgs/development/python-modules/google-nest-sdm/default.nix
index 47e86aa4a2df..6fab59b00440 100644
--- a/pkgs/development/python-modules/google-nest-sdm/default.nix
+++ b/pkgs/development/python-modules/google-nest-sdm/default.nix
@@ -11,7 +11,6 @@
   pytest-aiohttp,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   pyyaml,
   requests-oauthlib,
   setuptools,
@@ -22,8 +21,6 @@ buildPythonPackage rec {
   version = "9.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
-
   src = fetchFromGitHub {
     owner = "allenporter";
     repo = "python-google-nest-sdm";
