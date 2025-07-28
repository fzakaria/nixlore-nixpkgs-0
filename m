From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.flask-dramatiq: Fix pytest failure
Date: Mon, 28 Jul 2025 18:16:00 +0000
Message-ID: <429153.patch.d1c5f66dc3e1@nixpkgs.nixlore.dev>
In-Reply-To: <429153@nixpkgs.nixlore.dev>
References: <429153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429153/commits/d1c5f66dc3e1dc92f840631525b6532f1d25f5a8
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-dramatiq/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/flask-dramatiq/default.nix b/pkgs/development/python-modules/flask-dramatiq/default.nix
index 1be6b757ec38..96c9e60029fb 100644
--- a/pkgs/development/python-modules/flask-dramatiq/default.nix
+++ b/pkgs/development/python-modules/flask-dramatiq/default.nix
@@ -68,7 +68,6 @@ buildPythonPackage {
 
   disabledTestPaths = [
     "tests/func/"
-    "tests/unit"
   ];
 
   pythonImportsCheck = [ "flask_dramatiq" ];
