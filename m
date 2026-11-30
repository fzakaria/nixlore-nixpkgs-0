From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gpu-screen-recorder-notification: 1.3.9 -> 1.3.11
Date: Mon, 30 Nov 2026 03:01:44 +0000
Message-ID: <595338.patch.9bbc15d67a6b@nixpkgs.nixlore.dev>
In-Reply-To: <595338@nixpkgs.nixlore.dev>
References: <595338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595338/commits/9bbc15d67a6b9db89a1fd07a189666d49fb76c28
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.dec05eba.com/gpu-screen-recorder-notification/commit/?id=039792016770a501dff9028d8d30aae521c4dc69
---
 pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
index e21aca69d0b0..62a88a626db6 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder-notification";
-  version = "1.3.9";
+  version = "1.3.11";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchgit {
     url = "https://repo.dec05eba.com/gpu-screen-recorder-notification";
     tag = finalAttrs.version;
-    hash = "sha256-hPA1OLIxlwJAGTvUXWwgqRV3x5L+qkXGYa3A44w2nSc=";
+    hash = "sha256-fBNZukGrJ8yOfVtFWNelYGFiL4mZlSNuEC7eu5mQiLo=";
   };
 
   depsBuildBuild = [ pkg-config ];
