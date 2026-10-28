From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libheif: 1.23.6 -> 1.23.7
Date: Wed, 28 Oct 2026 19:10:51 +0000
Message-ID: <580196.patch.3ea73137b3ad@nixpkgs.nixlore.dev>
In-Reply-To: <580196@nixpkgs.nixlore.dev>
References: <580196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580196/commits/3ea73137b3adbd161e8ade4e157fee539c8f2c49
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/strukturag/libheif/compare/v1.23.6...v1.23.7
(cherry picked from commit 1f276247b3f694cd98342eff59f8ce5c66fe17e3)
---
 pkgs/by-name/li/libheif/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libheif/package.nix b/pkgs/by-name/li/libheif/package.nix
index 592510d94101..89222dcb3e7b 100644
--- a/pkgs/by-name/li/libheif/package.nix
+++ b/pkgs/by-name/li/libheif/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libheif";
-  version = "1.23.6";
+  version = "1.23.7";
 
   outputs = [
     "bin"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "strukturag";
     repo = "libheif";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-pZuVZWnk/gIvjZQ8G7k5HMMC3E4vGuLNID96KT7Qo7c=";
+    hash = "sha256-cC7a+xeEbWTw748+gYzpj0H9MGGgExXUndZrpFMoH40=";
   };
 
   nativeBuildInputs = [
