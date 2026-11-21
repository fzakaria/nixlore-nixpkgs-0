From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3Packages.holidays: 0.107 -> 0.108
Date: Sat, 21 Nov 2026 22:08:12 +0000
Message-ID: <591501.patch.82f3e1b7b30d@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/82f3e1b7b30d7098d280535f7c8878993a864d1a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vacanza/holidays/blob/v0.108/CHANGES.md
---
 pkgs/development/python-modules/holidays/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
index a181f902f0a8..5daf99de0fbc 100644
--- a/pkgs/development/python-modules/holidays/default.nix
+++ b/pkgs/development/python-modules/holidays/default.nix
@@ -51,6 +51,8 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ python-dateutil ];
 
+  pythonRelaxDeps = [ "python-dateutil" ];
+
   nativeCheckInputs = [
     importlib-metadata
     numpy
