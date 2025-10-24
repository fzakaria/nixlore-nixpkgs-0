From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pyswitchbot: remove disabled
Date: Fri, 24 Oct 2025 18:52:27 +0000
Message-ID: <455329.patch.dc2d44c24ccb@nixpkgs.nixlore.dev>
In-Reply-To: <455329@nixpkgs.nixlore.dev>
References: <455329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455329/commits/dc2d44c24ccb57c73fd9357969de5e6b2aae6066
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed pythonOlder dependency and its usage.
---
 pkgs/development/python-modules/pyswitchbot/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyswitchbot/default.nix b/pkgs/development/python-modules/pyswitchbot/default.nix
index 9f6538c14cee..b231fd1d0980 100644
--- a/pkgs/development/python-modules/pyswitchbot/default.nix
+++ b/pkgs/development/python-modules/pyswitchbot/default.nix
@@ -7,7 +7,6 @@
   cryptography,
   fetchFromGitHub,
   pyopenssl,
-  pythonOlder,
   pytest-asyncio,
   pytestCheckHook,
   requests,
@@ -19,8 +18,6 @@ buildPythonPackage rec {
   version = "0.72.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pySwitchbot";
