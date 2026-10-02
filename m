From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ejabberd:_26.07_=E2=86=92_26.09?=
Date: Fri, 02 Oct 2026 11:40:08 +0000
Message-ID: <569414.patch.a3b1a8fe2cb3@nixpkgs.nixlore.dev>
In-Reply-To: <569414@nixpkgs.nixlore.dev>
References: <569414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569414/commits/a3b1a8fe2cb394e609ba11b89669a8b20d91cb09
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 57ddd2f55adb20e2a54613c7cfb0fbac1ea3123f)
---
 pkgs/by-name/ej/ejabberd/package.nix    |  4 ++--
 pkgs/by-name/ej/ejabberd/rebar-deps.nix | 24 ++++++++++++------------
 2 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index 1cc813f36c66..bfbb59929f59 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -144,7 +144,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ejabberd";
-  version = "26.07";
+  version = "26.09";
 
   nativeBuildInputs = [
     makeWrapper
@@ -184,7 +184,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "processone";
     repo = "ejabberd";
     tag = finalAttrs.version;
-    hash = "sha256-YCcRXbhlIYV0cP4RLTknYnfSpkknLenvWOYs9kt7m3c=";
+    hash = "sha256-wSrzb+UOqCFp/vk+Q8spukKBzRqquIPt6fkmyVFAz0w=";
   };
 
   passthru.tests = {
diff --git a/pkgs/by-name/ej/ejabberd/rebar-deps.nix b/pkgs/by-name/ej/ejabberd/rebar-deps.nix
index ed664c9b0df5..4e0b37925d4c 100644
--- a/pkgs/by-name/ej/ejabberd/rebar-deps.nix
+++ b/pkgs/by-name/ej/ejabberd/rebar-deps.nix
@@ -24,11 +24,11 @@ let
     };
     xmpp = builder {
       name = "xmpp";
-      version = "1.13.4";
+      version = "1.13.5";
       src = fetchHex {
         pkg = "xmpp";
-        version = "1.13.4";
-        sha256 = "sha256-SzH/TjBtpKkwzgZ1/tTzw6+D9rOalgnootR0ffvq4NQ=";
+        version = "1.13.5";
+        sha256 = "sha256-qpYyd7qpa3dZ4JUt2TfxC8LUT+EEPKAz3oATFMr6vF0=";
       };
       beamDeps = [
         ezlib
@@ -41,11 +41,11 @@ let
     };
     stun = builder {
       name = "stun";
-      version = "1.2.22";
+      version = "1.2.23";
       src = fetchHex {
         pkg = "stun";
-        version = "1.2.22";
-        sha256 = "sha256-NAi0sR1SN6CI9TsmCgaUDDCxb0pICUiS1qkgThZDGIo=";
+        version = "1.2.23";
+        sha256 = "sha256-2KGp8/ZUvFEwRoQDtmyqXcJJ6oWEiB3FQELrwib84kk=";
       };
       beamDeps = [
         fast_tls
@@ -188,11 +188,11 @@ let
     };
     fast_xml = builder {
       name = "fast_xml";
-      version = "1.1.60";
+      version = "1.1.61";
       src = fetchHex {
         pkg = "fast_xml";
-        version = "1.1.60";
-        sha256 = "sha256-z54nSd1HIEcCy3oEq1BFZC+gCW/fyc/y6cptPyq9N8U=";
+        version = "1.1.61";
+        sha256 = "sha256-C9GFUP0dJRYFlkJNnAHAM6znSVviWZZ5ELxTNiIrVJk=";
       };
       beamDeps = [ p1_utils ];
     };
@@ -218,11 +218,11 @@ let
     };
     esip = builder {
       name = "esip";
-      version = "1.0.60";
+      version = "1.0.61";
       src = fetchHex {
         pkg = "esip";
-        version = "1.0.60";
-        sha256 = "sha256-BgTL1LvI2hWSwAgwz+MGIM5PZlurEZnRSjtF+v0DFE8=";
+        version = "1.0.61";
+        sha256 = "sha256-9SBZWihyCUNDYQGL9DBED6FAMY0o2aC7JVol2NJr87k=";
       };
       beamDeps = [
         fast_tls
