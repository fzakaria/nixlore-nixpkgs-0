From: "Casey Link" <unnamedrambler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clojure-lsp: 2025.06.06-19.04.49 -> 2025.08.15-17.11.38
Date: Sat, 16 Aug 2025 09:42:42 +0000
Message-ID: <434188.patch.858c07d0b4c3@nixpkgs.nixlore.dev>
In-Reply-To: <434188@nixpkgs.nixlore.dev>
References: <434188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434188/commits/858c07d0b4c329ef97bdbd03fa902917640d73ac
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/clojure-lsp/clojure-lsp/releases/tag/2025.08.15-17.11.38
---
 pkgs/by-name/cl/clojure-lsp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clojure-lsp/package.nix b/pkgs/by-name/cl/clojure-lsp/package.nix
index 9ccd78034f9f..bf62967b38e7 100644
--- a/pkgs/by-name/cl/clojure-lsp/package.nix
+++ b/pkgs/by-name/cl/clojure-lsp/package.nix
@@ -12,11 +12,11 @@
 
 buildGraalvmNativeImage (finalAttrs: {
   pname = "clojure-lsp";
-  version = "2025.06.06-19.04.49";
+  version = "2025.08.15-17.11.38";
 
   src = fetchurl {
     url = "https://github.com/clojure-lsp/clojure-lsp/releases/download/${finalAttrs.version}/clojure-lsp-standalone.jar";
-    hash = "sha256-MiCwqlgvA9u64Fs4kkJta34gtsapyelbU0be/9UBJsk=";
+    hash = "sha256-7nMUW/o/FK43mEOyRqqiLl0EFe68OT6dsZZCVERMYP0=";
   };
 
   extraNativeImageBuildArgs = [
