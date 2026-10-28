From: "Evert Provoost" <evert@eprovst.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] multiviewer-for-f1: 2.12.0 -> 2.16.1
Date: Wed, 28 Oct 2026 09:42:52 +0000
Message-ID: <579987.patch.585fc3f800f7@nixpkgs.nixlore.dev>
In-Reply-To: <579987@nixpkgs.nixlore.dev>
References: <579987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579987/commits/585fc3f800f7ee5094575083c3539bc19b5a1fbd
X-GitHub-Login: eprovst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://multiviewer.app/changelog#version-2.16.1
---
 pkgs/by-name/mu/multiviewer-for-f1/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
index 1e58e5612a47..7dbb59ab88a8 100644
--- a/pkgs/by-name/mu/multiviewer-for-f1/package.nix
+++ b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
@@ -34,11 +34,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "multiviewer-for-f1";
-  version = "2.12.0";
+  version = "2.16.1";
 
   src = fetchurl {
-    url = "https://releases.multiviewer.app/v/2.12.0/1/96R-0C1s8UqDUXq5RCvEsGVBneRwcCF0/multiviewer_2.12.0_amd64.deb";
-    hash = "sha256-eppdmS5ZdZDwwSvMDB3TZbXbbns0NvlSbCj0ydnR36A=";
+    url = "https://releases.multiviewer.app/v/2.16.1/1/lFlUvRVZ-9vBGAVOVI_zQctDOEkAQjYC/multiviewer_2.16.1_amd64.deb";
+    hash = "sha256-XzGK/buBvZ0YhEIa8WMbw8cB9CENekPMhcIxfaT1rO4=";
   };
 
   nativeBuildInputs = [
