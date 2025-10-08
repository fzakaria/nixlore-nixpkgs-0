From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] frogdata: 0.13 -> 0.22
Date: Wed, 08 Oct 2025 18:49:15 +0000
Message-ID: <450024.patch.767353c0cd6a@nixpkgs.nixlore.dev>
In-Reply-To: <450024@nixpkgs.nixlore.dev>
References: <450024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450024/commits/767353c0cd6a894f45cc9790658b18883966148c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frogdata/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/frogdata/package.nix b/pkgs/by-name/fr/frogdata/package.nix
index 65e1d95a75c4..7cb6486c2956 100644
--- a/pkgs/by-name/fr/frogdata/package.nix
+++ b/pkgs/by-name/fr/frogdata/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "frogdata";
-  version = "0.13";
+  version = "0.22";
 
   src = fetchFromGitHub {
     owner = "LanguageMachines";
     repo = "frogdata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f3rPjc8iYPVJsL6pez2WBw+rCxy6xm3DzOi8S+PDkvg=";
+    hash = "sha256-N5AA3y18nPpqrnkDpnTweucz6l1aabQyosX4OwPBUzo=";
   };
 
   nativeBuildInputs = [
