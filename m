From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.avidtools: remove disabled
Date: Wed, 21 Oct 2026 09:51:59 +0000
Message-ID: <576759.patch.92b8b2252228@nixpkgs.nixlore.dev>
In-Reply-To: <576759@nixpkgs.nixlore.dev>
References: <576759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576759/commits/92b8b22522282383b9d94165e56d7d9ff2ef191c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/avidtools/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/avidtools/default.nix b/pkgs/development/python-modules/avidtools/default.nix
index 47a837159b98..cea1ba3d65dc 100644
--- a/pkgs/development/python-modules/avidtools/default.nix
+++ b/pkgs/development/python-modules/avidtools/default.nix
@@ -8,7 +8,6 @@
   openai,
   poetry-core,
   pydantic,
-  pythonOlder,
   typing-extensions,
 }:
 
@@ -17,8 +16,6 @@ buildPythonPackage rec {
   version = "0.3.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-sx+g3yBJ478C8L2IhO1iYIzubsP6kTA2sCts3nwF23E=";
