From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] timblserver: 1.11 -> 1.19
Date: Wed, 08 Oct 2025 18:49:13 +0000
Message-ID: <450024.patch.5e490cd6dbdd@nixpkgs.nixlore.dev>
In-Reply-To: <450024@nixpkgs.nixlore.dev>
References: <450024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450024/commits/5e490cd6dbdd55fcd4a9bae5dd76f9f6d47d3510
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timblserver/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/timblserver/package.nix b/pkgs/by-name/ti/timblserver/package.nix
index 49dcd8ce6757..99424ef8a2bf 100644
--- a/pkgs/by-name/ti/timblserver/package.nix
+++ b/pkgs/by-name/ti/timblserver/package.nix
@@ -5,6 +5,7 @@
   gitUpdater,
   autoreconfHook,
   bzip2,
+  icu,
   libtar,
   libtool,
   pkg-config,
@@ -16,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "timblserver";
-  version = "1.11";
+  version = "1.19";
 
   src = fetchFromGitHub {
     owner = "LanguageMachines";
     repo = "timblserver";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TE6fsgr/L5GcBjFKlU6S1DiT8OKP6i7TVirxj/OfhlM=";
+    hash = "sha256-GNHPr8l+j1HNDyb6ZrfeBgd2kN5oUN6M9a8Gs+7v79w=";
   };
 
   nativeBuildInputs = [
@@ -31,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     bzip2
+    icu
     libtar
     libtool
     autoconf-archive
