From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/31] python314Packages.patool: switch to `_7zz`
Date: Mon, 20 Apr 2026 18:54:36 +0000
Message-ID: <511832.patch.9eb0ffe7ad25@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/9eb0ffe7ad25992a2cd8280bacd0b259b39bfd50
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/patool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/patool/default.nix b/pkgs/development/python-modules/patool/default.nix
index 0c355ca6c799..895009f4ca6e 100644
--- a/pkgs/development/python-modules/patool/default.nix
+++ b/pkgs/development/python-modules/patool/default.nix
@@ -7,7 +7,7 @@
   installShellFiles,
   argcomplete,
   pytestCheckHook,
-  p7zip,
+  _7zz,
   cabextract,
   zip,
   lzip,
@@ -24,7 +24,7 @@
 
 let
   compression-utilities = [
-    p7zip
+    _7zz
     gnutar
     unar
     cabextract
