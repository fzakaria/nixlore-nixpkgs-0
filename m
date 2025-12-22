From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] appflowy: 0.10.8 -> 0.10.9
Date: Mon, 22 Dec 2025 10:36:57 +0000
Message-ID: <473241.patch.5df2d8a219e5@nixpkgs.nixlore.dev>
In-Reply-To: <473241@nixpkgs.nixlore.dev>
References: <473241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473241/commits/5df2d8a219e5cc3f4185bdaaf56280523a09ce0c
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AppFlowy-IO/AppFlowy/releases/tag/0.10.7

https://github.com/AppFlowy-IO/AppFlowy/releases/tag/0.10.9
---
 pkgs/by-name/ap/appflowy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/appflowy/package.nix b/pkgs/by-name/ap/appflowy/package.nix
index 6473a2270495..b61cbd18ab26 100644
--- a/pkgs/by-name/ap/appflowy/package.nix
+++ b/pkgs/by-name/ap/appflowy/package.nix
@@ -27,11 +27,11 @@ let
     rec {
       x86_64-linux = {
         urlSuffix = "linux-x86_64.tar.gz";
-        hash = "sha256-UPwyLexOmuaVp611t5NR+n8OagFaZP9J/htep1Z8Rgs=";
+        hash = "sha256-iFbYq3S8Fw3yZhDHXZXklPXw26uttGmDFah3szwoIyw=";
       };
       x86_64-darwin = {
         urlSuffix = "macos-universal.zip";
-        hash = "sha256-5cLXQIO30n41ExhKhlRrRG5jVYFQt6Y8O4qIqpXgKDk=";
+        hash = "sha256-bLbmqLwGPPAtXHPc4Ggeqd9F1tDpakpnP3V6toS1DVI=";
       };
       aarch64-darwin = x86_64-darwin;
     }
@@ -40,7 +40,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "appflowy";
-  version = "0.10.8";
+  version = "0.10.9";
 
   src = fetchzip {
     url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${finalAttrs.version}/AppFlowy-${finalAttrs.version}-${dist.urlSuffix}";
