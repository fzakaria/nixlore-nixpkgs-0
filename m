From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eca: 0.171.1 -> 0.173.1
Date: Tue, 13 Jan 2026 00:50:19 +0000
Message-ID: <479537.patch.b296fc8c8fd8@nixpkgs.nixlore.dev>
In-Reply-To: <479537@nixpkgs.nixlore.dev>
References: <479537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479537/commits/b296fc8c8fd81b36d5b7ad797218a19b713b2cf1
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/eca/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ec/eca/package.nix b/pkgs/by-name/ec/eca/package.nix
index 829030d8679e..a13e55be5d63 100644
--- a/pkgs/by-name/ec/eca/package.nix
+++ b/pkgs/by-name/ec/eca/package.nix
@@ -11,11 +11,11 @@
 
 buildGraalvmNativeImage (finalAttrs: {
   pname = "eca";
-  version = "0.171.1";
+  version = "0.173.1";
 
   src = fetchurl {
     url = "https://github.com/editor-code-assistant/eca/releases/download/${finalAttrs.version}/eca.jar";
-    hash = "sha256-XofbLZM1d9U1f3ryAf31TO+tJG+B9hz5taGKJ1LpTjQ=";
+    hash = "sha256-7MN6wrw0ptcorN9HE8voKDEuovh6ygqvI4C6SaGM+DE=";
   };
 
   extraNativeImageBuildArgs = [
