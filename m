From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.aiohomeconnect: remove disabled
Date: Wed, 03 Dec 2025 16:22:50 +0000
Message-ID: <467524.patch.6843e6befa60@nixpkgs.nixlore.dev>
In-Reply-To: <467524@nixpkgs.nixlore.dev>
References: <467524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467524/commits/6843e6befa60751c9f030cc752eea8ac67c19b77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohomeconnect/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomeconnect/default.nix b/pkgs/development/python-modules/aiohomeconnect/default.nix
index a49ad54d65d8..10901fa9e15f 100644
--- a/pkgs/development/python-modules/aiohomeconnect/default.nix
+++ b/pkgs/development/python-modules/aiohomeconnect/default.nix
@@ -11,7 +11,6 @@
   pytest-cov-stub,
   pytest-httpx,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
   typer,
   uvicorn,
@@ -22,8 +21,6 @@ buildPythonPackage rec {
   version = "0.24.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
-
   src = fetchFromGitHub {
     owner = "MartinHjelmare";
     repo = "aiohomeconnect";
