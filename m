From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stellarium: 26.2 -> 26.3
Date: Mon, 28 Sep 2026 19:51:51 +0000
Message-ID: <567998.patch.98a9aca78ee5@nixpkgs.nixlore.dev>
In-Reply-To: <567998@nixpkgs.nixlore.dev>
References: <567998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567998/commits/98a9aca78ee5a20f398212a4cde905868553c509
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Stellarium/stellarium/releases/tag/v26.3
---
 pkgs/by-name/st/stellarium/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stellarium/package.nix b/pkgs/by-name/st/stellarium/package.nix
index eb4467640c1e..8e3ded1ccf12 100644
--- a/pkgs/by-name/st/stellarium/package.nix
+++ b/pkgs/by-name/st/stellarium/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stellarium";
-  version = "26.2";
+  version = "26.3";
 
   src = fetchFromGitHub {
     owner = "Stellarium";
     repo = "stellarium";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mNm79atM7G3p6jHmoK9Ix1+el1jP8ZNJHRaXcbObbdg=";
+    hash = "sha256-eEq5ubQLF2VaukpLG0pHSbIudChZwEIUdRteeY7VbpI=";
   };
 
   patches = [
