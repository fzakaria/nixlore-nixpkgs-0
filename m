From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cannelloni: 2.1.2 -> 2.1.3
Date: Fri, 27 Nov 2026 13:18:41 +0000
Message-ID: <594092.patch.bfd4b2595ef4@nixpkgs.nixlore.dev>
In-Reply-To: <594092@nixpkgs.nixlore.dev>
References: <594092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594092/commits/bfd4b2595ef47aa9aea3999c7fbf060baf8498c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cannelloni/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cannelloni/package.nix b/pkgs/by-name/ca/cannelloni/package.nix
index 4e10b10515dd..5ff3e3f83c62 100644
--- a/pkgs/by-name/ca/cannelloni/package.nix
+++ b/pkgs/by-name/ca/cannelloni/package.nix
@@ -11,12 +11,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cannelloni";
-  version = "2.1.2";
+  version = "2.1.3";
   src = fetchFromGitHub {
     owner = "mguentner";
     repo = "cannelloni";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TONHXDT0DTDPYREI0bMrumNI0wFB7FMt10UyoQYZ+es=";
+    hash = "sha256-vpNHv8+lQVfWT8uXonqYQx1CT8kF2sedzaEGwiTrxAA=";
   };
 
   nativeBuildInputs = [
