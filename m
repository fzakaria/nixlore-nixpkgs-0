From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.microsoft-kiota-serialization-multipart: remove disabled
Date: Fri, 02 Jan 2026 01:39:57 +0000
Message-ID: <476098.patch.9f3c18bdea1e@nixpkgs.nixlore.dev>
In-Reply-To: <476098@nixpkgs.nixlore.dev>
References: <476098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476098/commits/9f3c18bdea1ea5e22189f14e5e4e15b02fa25ec5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed pythonOlder restriction for version 3.8.
---
 .../microsoft-kiota-serialization-multipart/default.nix        | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/microsoft-kiota-serialization-multipart/default.nix b/pkgs/development/python-modules/microsoft-kiota-serialization-multipart/default.nix
index 13db4aa53d2b..405c3529c5b6 100644
--- a/pkgs/development/python-modules/microsoft-kiota-serialization-multipart/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-serialization-multipart/default.nix
@@ -8,7 +8,6 @@
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
-  pythonOlder,
   gitUpdater,
 }:
 
@@ -17,8 +16,6 @@ buildPythonPackage rec {
   version = "1.9.8";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "kiota-python";
