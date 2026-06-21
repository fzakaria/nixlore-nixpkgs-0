From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlang: 0.5 -> 0.5.1
Date: Sun, 21 Jun 2026 12:28:04 +0000
Message-ID: <533897.patch.849c615b174c@nixpkgs.nixlore.dev>
In-Reply-To: <533897@nixpkgs.nixlore.dev>
References: <533897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533897/commits/849c615b174c4c224bafe76077531bef25ce3452
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vlang/v/releases/tag/0.5.1

Assisted-by: pi coding agent / Mika (OpenAI GPT-5.5)
---
 pkgs/by-name/vl/vlang/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/vl/vlang/package.nix b/pkgs/by-name/vl/vlang/package.nix
index 3c9b30ee5e2f..5e9fd1cc8ecc 100644
--- a/pkgs/by-name/vl/vlang/package.nix
+++ b/pkgs/by-name/vl/vlang/package.nix
@@ -16,7 +16,7 @@
 }:
 
 let
-  version = "0.5";
+  version = "0.5.1";
   ptraceSubstitution = ''
     #include <sys/types.h>
     #include <sys/ptrace.h>
@@ -25,12 +25,12 @@ let
   # So we fix its rev to correspond to the V version.
   vc = stdenv.mkDerivation {
     pname = "v.c";
-    version = "0.5";
+    version = "0.5.1";
     src = fetchFromGitHub {
       owner = "vlang";
       repo = "vc";
-      rev = "294bff4ef87427743d0b35c0f7eb1b34a6dd061b";
-      hash = "sha256-NZR9Sxa9+iI0hGjB7Hwxl24K0Ra6ZJiUTk9yHp1J7kw=";
+      rev = "f461dfebcdfac3c75fdf28fec80c07f0a7a9a53d";
+      hash = "sha256-GsciyAqCVbLpC6L+HFX90+1yX1Iq/GIBZIIzLVXbFN0=";
     };
 
     # patch the ptrace reference for darwin
@@ -48,8 +48,8 @@ let
   markdown = fetchFromGitHub {
     owner = "vlang";
     repo = "markdown";
-    rev = "5a1c9d82669e765493abe19488eaef0252c97dac";
-    hash = "sha256-d/HGVYbbMv7cmF3I4LzD6N0gXSd8CJlPp0la3nPe1dw=";
+    rev = "6ecbf4c519de2ca4cb26432bb2653c9cb9f17309";
+    hash = "sha256-tFOI9Dh1yvFtsWHr4JvFUonbI6la3aj47YmfuFt3unI=";
   };
   boehmgcStatic = boehmgc.override {
     enableStatic = true;
@@ -63,7 +63,7 @@ stdenv.mkDerivation {
     owner = "vlang";
     repo = "v";
     rev = version;
-    hash = "sha256-iS9tXeEsEjxEpgJNjz/08MQfZkSfFZWHy0CMurITr+E=";
+    hash = "sha256-f9YtL2+gWvFI/fX09CtQlPRLDZT7D6K8bRQvXApXByU=";
   };
 
   propagatedBuildInputs = [
