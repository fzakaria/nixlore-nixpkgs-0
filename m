From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libheif: 1.21.2 -> 1.22.2
Date: Fri, 29 May 2026 15:33:37 +0000
Message-ID: <525621.patch.bd4354a482ba@nixpkgs.nixlore.dev>
In-Reply-To: <525621@nixpkgs.nixlore.dev>
References: <525621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525621/commits/bd4354a482ba98e5912e25686242d4c99736bcc3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fd4f3737156ff8f2aa524f07771581c3b29ca103)
---
 pkgs/by-name/li/libheif/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libheif/package.nix b/pkgs/by-name/li/libheif/package.nix
index 7d4912e77598..a24d7986b884 100644
--- a/pkgs/by-name/li/libheif/package.nix
+++ b/pkgs/by-name/li/libheif/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libheif";
-  version = "1.21.2";
+  version = "1.22.2";
 
   outputs = [
     "bin"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "strukturag";
     repo = "libheif";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-odkJ0wZSGoZ7mX9fkaNREDpMvQuQA9HKaf3so1dYrbc=";
+    hash = "sha256-z5vTfZATfwDn8Zwqt3piS7PaOQQ3UG+u20sR6j+dsUg=";
   };
 
   nativeBuildInputs = [
