From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.sectxt: remove disabled
Date: Tue, 16 Dec 2025 19:56:27 +0000
Message-ID: <471447.patch.f729e86b5138@nixpkgs.nixlore.dev>
In-Reply-To: <471447@nixpkgs.nixlore.dev>
References: <471447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471447/commits/f729e86b51383639bf268e9b71f1fac3faae9bb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sectxt/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/sectxt/default.nix b/pkgs/development/python-modules/sectxt/default.nix
index d9820083b5c3..42dad0d8aad1 100644
--- a/pkgs/development/python-modules/sectxt/default.nix
+++ b/pkgs/development/python-modules/sectxt/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  pythonOlder,
   requests,
   python-dateutil,
   langcodes,
@@ -18,8 +17,6 @@ buildPythonPackage rec {
   version = "0.9.8";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "DigitalTrustCenter";
     repo = "sectxt";
