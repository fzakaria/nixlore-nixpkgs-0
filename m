From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libtfr: 2.1.10 -> 2.2.0
Date: Thu, 20 Aug 2026 20:09:07 +0000
Message-ID: <554806.patch.45703b8f14bc@nixpkgs.nixlore.dev>
In-Reply-To: <554806@nixpkgs.nixlore.dev>
References: <554806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554806/commits/45703b8f14bcc2da07306fe33c60c426c527e2fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libtfr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libtfr/default.nix b/pkgs/development/python-modules/libtfr/default.nix
index abc90968f1d3..ba406c38ff49 100644
--- a/pkgs/development/python-modules/libtfr/default.nix
+++ b/pkgs/development/python-modules/libtfr/default.nix
@@ -19,12 +19,12 @@
 }:
 buildPythonPackage rec {
   pname = "libtfr";
-  version = "2.1.10";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-3iW9LevxZwzxxFmXoIayVA/zJPzq6i7jMFwVfZLttDY=";
+    hash = "sha256-+fq5cpBiY5AJYDoxEAoQG8iEoEDfhHqChBAky1jKD/g=";
   };
 
   nativeBuildInputs = [
