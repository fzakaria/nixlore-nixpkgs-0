From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.peakrdl-cheader: remove unnused dependency
Date: Sun, 05 Jul 2026 21:23:00 +0000
Message-ID: <538786.patch.27bd73bfe6ac@nixpkgs.nixlore.dev>
In-Reply-To: <538786@nixpkgs.nixlore.dev>
References: <538786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538786/commits/27bd73bfe6ac60bc6919091f242a15f2af485c03
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/peakrdl-cheader/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/peakrdl-cheader/default.nix b/pkgs/development/python-modules/peakrdl-cheader/default.nix
index 1bef65a58fee..c7e605089f63 100644
--- a/pkgs/development/python-modules/peakrdl-cheader/default.nix
+++ b/pkgs/development/python-modules/peakrdl-cheader/default.nix
@@ -4,7 +4,6 @@
   gitUpdater,
   jinja2,
   lib,
-  peakrdl,
   setuptools,
   setuptools-scm,
   systemrdl-compiler,
@@ -30,7 +29,6 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     jinja2
-    peakrdl
     systemrdl-compiler
   ];
 
