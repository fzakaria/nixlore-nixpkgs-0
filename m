From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/39] python3Packages.pydeck: 0.9.1 -> 0.9.2
Date: Thu, 02 Jul 2026 11:07:13 +0000
Message-ID: <537770.patch.d755b88d68de@nixpkgs.nixlore.dev>
In-Reply-To: <537770@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770/commits/d755b88d68de1911898d911fb22fdf6d5f39edd0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydeck/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
index d7c7de2030eb..866834959dfd 100644
--- a/pkgs/development/python-modules/pydeck/default.nix
+++ b/pkgs/development/python-modules/pydeck/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage rec {
   pname = "pydeck";
-  version = "0.9.1";
+  version = "0.9.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-90R1rmN5UdY/LuWDJnV/jU+c2fKkV89ClQcVAD4stgU=";
+    hash = "sha256-wQ2QNegerWOFJkysjRlAJHH2hmoVyh998UAPUhQrz4c=";
   };
 
   # upstream has an invalid pyproject.toml
