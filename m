From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/47] python3Packages.pypdf2: remove superfluous pythonOlder
Date: Mon, 19 Jan 2026 15:53:36 +0000
Message-ID: <481668.patch.9c2a28410f27@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668/commits/9c2a28410f275602fb7c09be54aefad07b579bed
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypdf2/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf2/default.nix b/pkgs/development/python-modules/pypdf2/default.nix
index 3dd1a8166818..1fbf80ad74c6 100644
--- a/pkgs/development/python-modules/pypdf2/default.nix
+++ b/pkgs/development/python-modules/pypdf2/default.nix
@@ -3,8 +3,6 @@
   fetchPypi,
   flit-core,
   lib,
-  pythonOlder,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
@@ -21,8 +19,6 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ flit-core ];
 
-  dependencies = lib.optionals (pythonOlder "3.10") [ typing-extensions ];
-
   # no test
   doCheck = false;
 
