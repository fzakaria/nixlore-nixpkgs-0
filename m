From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bsdiff4: 1.4.1 -> 1.4.2
Date: Fri, 13 Nov 2026 07:15:42 +0000
Message-ID: <587541.patch.c3275d8a3c6f@nixpkgs.nixlore.dev>
In-Reply-To: <587541@nixpkgs.nixlore.dev>
References: <587541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587541/commits/c3275d8a3c6f5cdda23e9b14a6654d24cef1c9c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bsdiff4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bsdiff4/default.nix b/pkgs/development/python-modules/bsdiff4/default.nix
index 1fe00bbeae71..f93e67f0d61e 100644
--- a/pkgs/development/python-modules/bsdiff4/default.nix
+++ b/pkgs/development/python-modules/bsdiff4/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bsdiff4";
-  version = "1.4.1";
+  version = "1.4.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-1m/n1sUOpTOqhgrHZongXPsKP4x71nMN31CJqUj2asU=";
+    hash = "sha256-P/1Niy1bnw8cQn5PtYUS3IikzIB2I7crwOleC6ohxws=";
   };
 
   build-system = [ setuptools ];
