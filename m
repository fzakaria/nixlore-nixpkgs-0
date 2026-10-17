From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.denon-rs232: remove diabled
Date: Sat, 17 Oct 2026 07:23:13 +0000
Message-ID: <575161.patch.23e5e70ae61b@nixpkgs.nixlore.dev>
In-Reply-To: <575161@nixpkgs.nixlore.dev>
References: <575161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575161/commits/23e5e70ae61bbefa43861ea254131b6c16138461
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/denon-rs232/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/denon-rs232/default.nix b/pkgs/development/python-modules/denon-rs232/default.nix
index a2eceb952665..aa5448fdc167 100644
--- a/pkgs/development/python-modules/denon-rs232/default.nix
+++ b/pkgs/development/python-modules/denon-rs232/default.nix
@@ -5,7 +5,6 @@
   pytest-asyncio,
   pytest-timeout,
   pytestCheckHook,
-  pythonOlder,
   serialx,
   uv-build,
 }:
@@ -15,8 +14,6 @@ buildPythonPackage (finalAttrs: {
   version = "4.3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "denon-rs232";
