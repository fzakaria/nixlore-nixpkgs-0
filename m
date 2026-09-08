From: "tree-sapii" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jitsi-meet-electron: 2026.5.0 -> 2026.8.0, bump electron to v43
Date: Tue, 08 Sep 2026 00:19:17 +0000
Message-ID: <561096.patch.f37d932656c2@nixpkgs.nixlore.dev>
In-Reply-To: <561096@nixpkgs.nixlore.dev>
References: <561096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561096/commits/f37d932656c2569730731721fc58f38a26911800
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jitsi-meet-electron/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ji/jitsi-meet-electron/package.nix b/pkgs/by-name/ji/jitsi-meet-electron/package.nix
index 6ffde69d8acb..77d0632895aa 100644
--- a/pkgs/by-name/ji/jitsi-meet-electron/package.nix
+++ b/pkgs/by-name/ji/jitsi-meet-electron/package.nix
@@ -16,21 +16,21 @@
   libxtst,
   zlib,
 
-  electron_41,
+  electron_43,
 }:
 
 let
-  electron = electron_41;
+  electron = electron_43;
 in
 buildNpmPackage rec {
   pname = "jitsi-meet-electron";
-  version = "2026.5.0";
+  version = "2026.8.0";
 
   src = fetchFromGitHub {
     owner = "jitsi";
     repo = "jitsi-meet-electron";
     rev = "v${version}";
-    hash = "sha256-yeYDft2d2RHNXYrmnHlBzsZ43bvBgwwsqxQr/Q+/AuQ=";
+    hash = "sha256-KEAUUnk/IiEYLyyzV/MtdIeeBa1SrqCG+6bAH8ZMwKw=";
   };
 
   nativeBuildInputs = [
@@ -52,7 +52,7 @@ buildNpmPackage rec {
     zlib
   ];
 
-  npmDepsHash = "sha256-5y7q6SnA9s85+HFOhqif1N8XRO7ekGJ4nfVbWZ/diuI=";
+  npmDepsHash = "sha256-GaDpFNzug/2cUYfJeoVOg38up6uf1UrWa6mDP73NZPY=";
 
   makeCacheWritable = true;
 
