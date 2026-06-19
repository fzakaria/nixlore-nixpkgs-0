From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] cdemu-*: update to latest versions
Date: Fri, 19 Jun 2026 01:09:21 +0000
Message-ID: <533156.patch.c4d7a54601e0@nixpkgs.nixlore.dev>
In-Reply-To: <533156@nixpkgs.nixlore.dev>
References: <533156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533156/commits/c4d7a54601e057c9d02d5a7a7e71de0aeef2b9c7
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cdemu-daemon: 3.2.7 -> 3.3.0

cdemu-client: 3.2.5 -> 3.3.0

gcdemu: 3.2.6 -> 3.3.0

image-analyzer: 3.2.6 -> 3.3.0

libmirage: 3.2.10 -> 3.3.1
(cherry picked from commit a156cab325bea0dfd51321aab1de2126b9d75efc)
---
 pkgs/by-name/cd/cdemu-client/package.nix   | 4 ++--
 pkgs/by-name/cd/cdemu-daemon/package.nix   | 4 ++--
 pkgs/by-name/gc/gcdemu/package.nix         | 4 ++--
 pkgs/by-name/im/image-analyzer/package.nix | 4 ++--
 pkgs/by-name/li/libmirage/package.nix      | 4 ++--
 5 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/cd/cdemu-client/package.nix b/pkgs/by-name/cd/cdemu-client/package.nix
index 54abd96a1d23..9e409d46fb4c 100644
--- a/pkgs/by-name/cd/cdemu-client/package.nix
+++ b/pkgs/by-name/cd/cdemu-client/package.nix
@@ -11,11 +11,11 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cdemu-client";
-  version = "3.2.5";
+  version = "3.3.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/cdemu/cdemu-client-${finalAttrs.version}.tar.xz";
-    hash = "sha256-py2F61v8vO0BCM18GCflAiD48deZjbMM6wqoCDZsOd8=";
+    hash = "sha256-WiKm00ZKUDeHX6RII4+JKruAzUyWzZWyI0iZeDqksnA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/cd/cdemu-daemon/package.nix b/pkgs/by-name/cd/cdemu-daemon/package.nix
index 4f5f43c006dd..f25748b01c85 100644
--- a/pkgs/by-name/cd/cdemu-daemon/package.nix
+++ b/pkgs/by-name/cd/cdemu-daemon/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdemu-daemon";
-  version = "3.2.7";
+  version = "3.3.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/cdemu/cdemu-daemon-${finalAttrs.version}.tar.xz";
-    hash = "sha256-EKh2G6RA9Yq46BpTAqN2s6TpLJb8gwDuEpGiwdGcelc=";
+    hash = "sha256-AYHjiOAQdu685gc6p0j2QNtCmTYTWix1kzWQZYvGPWU=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gc/gcdemu/package.nix b/pkgs/by-name/gc/gcdemu/package.nix
index 82586645a2fa..3cd67894358e 100644
--- a/pkgs/by-name/gc/gcdemu/package.nix
+++ b/pkgs/by-name/gc/gcdemu/package.nix
@@ -16,11 +16,11 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gcdemu";
-  version = "3.2.6";
+  version = "3.3.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/cdemu/gcdemu-${finalAttrs.version}.tar.xz";
-    hash = "sha256-w4vzKoSotL5Cjfr4Cu4YhNSWXJqS+n/vySrwvbhR1zA=";
+    hash = "sha256-C9d4Rv47kQhs2kbTCwAUcdm+dcljA8IVkwhLJHJpUS0=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/im/image-analyzer/package.nix b/pkgs/by-name/im/image-analyzer/package.nix
index 16e8c6616460..364286765d26 100644
--- a/pkgs/by-name/im/image-analyzer/package.nix
+++ b/pkgs/by-name/im/image-analyzer/package.nix
@@ -16,11 +16,11 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "image-analyzer";
-  version = "3.2.6";
+  version = "3.3.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/cdemu/image-analyzer-${finalAttrs.version}.tar.xz";
-    hash = "sha256-7I8RUgd+k3cEzskJGbziv1f0/eo5QQXn62wGh/Y5ozc=";
+    hash = "sha256-N2aufwYEBVx7z2Vo7Qi4DP2MsDXXr5LrQdeNYOtNGnU=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/li/libmirage/package.nix b/pkgs/by-name/li/libmirage/package.nix
index 7b2427774cb8..f45a1342ab26 100644
--- a/pkgs/by-name/li/libmirage/package.nix
+++ b/pkgs/by-name/li/libmirage/package.nix
@@ -22,11 +22,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmirage";
-  version = "3.2.10";
+  version = "3.3.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/cdemu/libmirage-${finalAttrs.version}.tar.xz";
-    hash = "sha256-+T5Gu3VcprCkSJcq/kTySRnNI7nc+GbRtctLkzPhgK4=";
+    hash = "sha256-mstOGdmKJXRUrQA5F1DZGqVuY+f25Q5ZpdOXPx4MZRI=";
   };
 
   env = {
