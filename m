From: "bernelius" <bob@bernelius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] decent-sampler: 1.41.0 -> 1.42.1
Date: Fri, 13 Nov 2026 09:16:21 +0000
Message-ID: <587570.patch.b0399cdd859e@nixpkgs.nixlore.dev>
In-Reply-To: <587570@nixpkgs.nixlore.dev>
References: <587570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587570/commits/b0399cdd859e82fe3cc298ac4957cfa7cceec40c
X-GitHub-Login: bernelius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.42.1: Fixed a crash that could happen when moving the mod wheel (or
another MIDI controller) in presets whose controls respond to it
(0000614).

1.42.0: This update adds a simple UI Designer, a way to build a preset’s
interface by dragging controls onto it, along with two new
time-stretching modes that keep a sample the same length on every key.
It also fixes old DAW sessions that went silent and makes iPad purchases
download properly.

full changelog here:
https://store.decentsamples.com/downloads/decent-sampler/versions
---
 pkgs/by-name/de/decent-sampler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
index 5b56c69bf0b4..37ddb6955260 100644
--- a/pkgs/by-name/de/decent-sampler/package.nix
+++ b/pkgs/by-name/de/decent-sampler/package.nix
@@ -17,7 +17,7 @@
 
 let
   pname = "decent-sampler";
-  version = "1.41.0";
+  version = "1.42.1";
 
   icon = fetchurl {
     url = "https://www.decentsamples.com/wp-content/uploads/2018/09/cropped-Favicon_512x512.png";
@@ -30,7 +30,7 @@ let
     src = fetchzip {
       # Download page: https://store.decentsamples.com/downloads/decent-sampler/versions
       url = "https://cdn.decentsamples.com/production/builds/ds/${version}/Decent_Sampler-${version}-Linux-Static-x86_64.tar.gz";
-      hash = "sha256-tEa25jq40imbx16L0bFe6OTco3FotNPOQbQhtgNwzdc=";
+      hash = "sha256-60PYyE6eizfprCQfFWjiC7hh8Q8e03McNSvjwvC74ig=";
     };
 
     nativeBuildInputs = [
