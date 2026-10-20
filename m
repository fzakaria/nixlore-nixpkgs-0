From: "bernelius" <bob@bernelius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] decent-sampler: 1.18.1 -> 1.38.0
Date: Tue, 20 Oct 2026 09:40:27 +0000
Message-ID: <576313.patch.ec37d721dda8@nixpkgs.nixlore.dev>
In-Reply-To: <576313@nixpkgs.nixlore.dev>
References: <576313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576313/commits/ec37d721dda801353389ed668c802c202938c8b7
X-GitHub-Login: bernelius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelogs at
https://store.decentsamples.com/downloads/decent-sampler/versions
---
 pkgs/by-name/de/decent-sampler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
index 7026c890da24..2b48cce99618 100644
--- a/pkgs/by-name/de/decent-sampler/package.nix
+++ b/pkgs/by-name/de/decent-sampler/package.nix
@@ -17,7 +17,7 @@
 
 let
   pname = "decent-sampler";
-  version = "1.18.1";
+  version = "1.38.0";
 
   icon = fetchurl {
     url = "https://www.decentsamples.com/wp-content/uploads/2018/09/cropped-Favicon_512x512.png";
@@ -30,7 +30,7 @@ let
     src = fetchzip {
       # Download page: https://store.decentsamples.com/downloads/decent-sampler/versions
       url = "https://cdn.decentsamples.com/production/builds/ds/${version}/Decent_Sampler-${version}-Linux-Static-x86_64.tar.gz";
-      hash = "sha256-wL9L4I2iw9r3r69TOr37XXEs3iECMuNGX9Ez63P/f8w=";
+      hash = "sha256-96VFC4ulD7auvX8vC202HrmZ5evXI7oOpJOG0ERUcXI=";
     };
 
     nativeBuildInputs = [
