From: "bernelius" <bob@bernelius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] decent-sampler: 1.42.1 -> 1.43.2
Date: Thu, 19 Nov 2026 09:56:55 +0000
Message-ID: <590313.patch.2b6cb075327f@nixpkgs.nixlore.dev>
In-Reply-To: <590313@nixpkgs.nixlore.dev>
References: <590313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590313/commits/2b6cb075327f92f67b1585f62998116755f7d871
X-GitHub-Login: bernelius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog at
https://store.decentsamples.com/downloads/decent-sampler/versions
---
 pkgs/by-name/de/decent-sampler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
index 37ddb6955260..fbffb4cb63e5 100644
--- a/pkgs/by-name/de/decent-sampler/package.nix
+++ b/pkgs/by-name/de/decent-sampler/package.nix
@@ -17,7 +17,7 @@
 
 let
   pname = "decent-sampler";
-  version = "1.42.1";
+  version = "1.43.2";
 
   icon = fetchurl {
     url = "https://www.decentsamples.com/wp-content/uploads/2018/09/cropped-Favicon_512x512.png";
@@ -30,7 +30,7 @@ let
     src = fetchzip {
       # Download page: https://store.decentsamples.com/downloads/decent-sampler/versions
       url = "https://cdn.decentsamples.com/production/builds/ds/${version}/Decent_Sampler-${version}-Linux-Static-x86_64.tar.gz";
-      hash = "sha256-60PYyE6eizfprCQfFWjiC7hh8Q8e03McNSvjwvC74ig=";
+      hash = "sha256-XS+8jygluwc8Z6qR9Qkipges+chb+77TouG7+HA6v/I=";
     };
 
     nativeBuildInputs = [
