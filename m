From: "bernelius" <bob@bernelius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] decent-sampler: 1.40.1 -> 1.41.0
Date: Fri, 06 Nov 2026 18:31:58 +0000
Message-ID: <584119.patch.a6fd5375f0d0@nixpkgs.nixlore.dev>
In-Reply-To: <584119@nixpkgs.nixlore.dev>
References: <584119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584119/commits/a6fd5375f0d0959e412615567b5a75dcd3345691
X-GitHub-Login: bernelius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://store.decentsamples.com/downloads/decent-sampler/versions:
This update adds transposing, a true monophonic “return to the held
note”, release samples that depend on how long a key was held,
per-channel groups and random start points and delays, and fixes
automation in offline bounces.
---
 pkgs/by-name/de/decent-sampler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
index 8d98e49a7abb..5b56c69bf0b4 100644
--- a/pkgs/by-name/de/decent-sampler/package.nix
+++ b/pkgs/by-name/de/decent-sampler/package.nix
@@ -17,7 +17,7 @@
 
 let
   pname = "decent-sampler";
-  version = "1.40.1";
+  version = "1.41.0";
 
   icon = fetchurl {
     url = "https://www.decentsamples.com/wp-content/uploads/2018/09/cropped-Favicon_512x512.png";
@@ -30,7 +30,7 @@ let
     src = fetchzip {
       # Download page: https://store.decentsamples.com/downloads/decent-sampler/versions
       url = "https://cdn.decentsamples.com/production/builds/ds/${version}/Decent_Sampler-${version}-Linux-Static-x86_64.tar.gz";
-      hash = "sha256-9cN5J9HXycZjyr+CNf5aeJu0iwPtxpIS4MAgvznWdVE=";
+      hash = "sha256-tEa25jq40imbx16L0bFe6OTco3FotNPOQbQhtgNwzdc=";
     };
 
     nativeBuildInputs = [
