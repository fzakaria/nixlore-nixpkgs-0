From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] cherry-studio: 1.4.0 -> 1.4.1
Date: Mon, 29 Sep 2025 21:39:47 +0000
Message-ID: <447310.patch.578d61068024@nixpkgs.nixlore.dev>
In-Reply-To: <447310@nixpkgs.nixlore.dev>
References: <447310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447310/commits/578d610680240aec01f4af52aab5d32471b111cf
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 174483f2530199da6a106379d8d9d8e6f9dcd20a)
---
 pkgs/by-name/ch/cherry-studio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/cherry-studio/package.nix b/pkgs/by-name/ch/cherry-studio/package.nix
index d96a6359c520..0e199b0e5b22 100644
--- a/pkgs/by-name/ch/cherry-studio/package.nix
+++ b/pkgs/by-name/ch/cherry-studio/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cherry-studio";
-  version = "1.4.0";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "CherryHQ";
     repo = "cherry-studio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lzLuivTrbWwKFX79UYtRFuR97N7yZC0PMsf2PWkaA+o=";
+    hash = "sha256-5TxOrtgreOCz+UdwOwZD60ayGqjcTdvqQJcXWWrVRe4=";
   };
 
   postPatch = ''
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-nj6Y6mv7Rb7apA7sRv0Ihl+D67ophLQvKomnYy2akc0=";
+    hash = "sha256-iHjH5dbC7WHQ5dC8FLqTozRvpe29hWKxf7IA/m/DkG0=";
   };
 
   nativeBuildInputs = [
