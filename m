From: "Dvd-Znf" <email@dvdznf.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komac: 2.17.1 -> 2.17.2
Date: Wed, 04 Nov 2026 01:34:49 +0000
Message-ID: <582948.patch.f85f2207e1d5@nixpkgs.nixlore.dev>
In-Reply-To: <582948@nixpkgs.nixlore.dev>
References: <582948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582948/commits/f85f2207e1d58d35b55aaa19b04e4751b3edd88e
X-GitHub-Login: Dvd-Znf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komac/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
index e60d413f71ed..664ab0b130ea 100644
--- a/pkgs/by-name/ko/komac/package.nix
+++ b/pkgs/by-name/ko/komac/package.nix
@@ -16,16 +16,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "komac";
-  version = "2.17.1";
+  version = "2.17.2";
 
   src = fetchFromGitHub {
     owner = "russellbanks";
     repo = "Komac";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3WhdMvQX6tFC5UHU8+/8+6kXzPRwVybIdhOyUA9w1Ek=";
+    hash = "sha256-yhNPM872yYjVh6EZzJGI04K/YJtCmCJXVWuD+2kgfac=";
   };
 
-  cargoHash = "sha256-zbEzUFomMBzQNCwXkS9srEJTQJ7ucebzYZpmeLBQhmg=";
+  cargoHash = "sha256-iTzFxYR2+1WKqY0gp8xPxRSC9a3Eud/fAv3BsAamTsI=";
 
   nativeBuildInputs = [
     pkg-config
