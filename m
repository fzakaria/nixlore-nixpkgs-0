From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libuuu: 1.5.220 -> 1.5.222
Date: Thu, 14 Aug 2025 19:13:31 +0000
Message-ID: <433754.patch.bfd2d0210a44@nixpkgs.nixlore.dev>
In-Reply-To: <433754@nixpkgs.nixlore.dev>
References: <433754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433754/commits/bfd2d0210a4464c660d0e0a58dc9961c355d162f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libuuu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libuuu/default.nix b/pkgs/development/python-modules/libuuu/default.nix
index 855d5cdd7a7a..660be8c1f0ea 100644
--- a/pkgs/development/python-modules/libuuu/default.nix
+++ b/pkgs/development/python-modules/libuuu/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "libuuu";
-  version = "1.5.220";
+  version = "1.5.222";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-dtp8Izu2A9Zr1+qkTNPS8cAiZwWf8weS71zzIQtd2mM=";
+    hash = "sha256-idPz7CHixeS/YQwDmADMtAhS4Qwzrj53vDvUfb8pmpQ=";
   };
 
   build-system = [
