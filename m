From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/42] gitrs: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:25 +0000
Message-ID: <597288.patch.8ba72be74212@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/8ba72be742123d9d355640882d3acde6ea41e336
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b03880561bb4468e3e25193353e0d6e4bec6582f)
---
 pkgs/by-name/gi/gitrs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitrs/package.nix b/pkgs/by-name/gi/gitrs/package.nix
index 529f01485153..955b18de714c 100644
--- a/pkgs/by-name/gi/gitrs/package.nix
+++ b/pkgs/by-name/gi/gitrs/package.nix
@@ -7,7 +7,7 @@
   libgit2,
   libiconv,
   rustPlatform,
-  libz,
+  zlib,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
-    libz
+    zlib
   ];
 
   meta = {
