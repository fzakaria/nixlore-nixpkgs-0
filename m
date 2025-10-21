From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcmatrix: 0.0.3 -> 0.0.4
Date: Tue, 21 Oct 2025 02:48:35 +0000
Message-ID: <454073.patch.ff49ecfad82b@nixpkgs.nixlore.dev>
In-Reply-To: <454073@nixpkgs.nixlore.dev>
References: <454073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454073/commits/ff49ecfad82b63b2264f0636fafaf0e0be3688db
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://source.puri.sm/Librem5/libcmatrix/-/compare/v0.0.3...0.0.4

Changelog: https://source.puri.sm/Librem5/libcmatrix/-/blob/v0.0.4/NEWS
---
 pkgs/by-name/li/libcmatrix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcmatrix/package.nix b/pkgs/by-name/li/libcmatrix/package.nix
index 2356e3936073..b12a53b70f3b 100644
--- a/pkgs/by-name/li/libcmatrix/package.nix
+++ b/pkgs/by-name/li/libcmatrix/package.nix
@@ -17,14 +17,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcmatrix";
-  version = "0.0.3";
+  version = "0.0.4";
 
   src = fetchFromGitLab {
     domain = "source.puri.sm";
     owner = "Librem5";
     repo = "libcmatrix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Usaqkb6zClVtYCL1VUv4iNeKs2GZECO9sOdPk3N8iLM=";
+    hash = "sha256-MyjgxOJmaDylPA2AENZPR+dfh2UN1H93ZOLMlycEmTw=";
   };
 
   nativeBuildInputs = [
