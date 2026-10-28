From: "Evert Provoost" <evert@eprovst.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] multiviewer-for-f1: 2.8.4 -> 2.12.0
Date: Wed, 28 Oct 2026 09:42:48 +0000
Message-ID: <579987.patch.5ab02e81f497@nixpkgs.nixlore.dev>
In-Reply-To: <579987@nixpkgs.nixlore.dev>
References: <579987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579987/commits/5ab02e81f4975860f4743adfd812d6970602c60d
X-GitHub-Login: eprovst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://multiviewer.app/changelog#version-2.12.0
---
 pkgs/by-name/mu/multiviewer-for-f1/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
index 1907bf4f011c..c2ab2926caa3 100644
--- a/pkgs/by-name/mu/multiviewer-for-f1/package.nix
+++ b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
@@ -32,11 +32,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "multiviewer-for-f1";
-  version = "2.8.4";
+  version = "2.12.0";
 
   src = fetchurl {
-    url = "https://releases.multiviewer.app/download/518116281/multiviewer_2.8.4_amd64.deb";
-    hash = "sha256-CTaFtxoV8XEBhD9b8dPLPqHloc1MoHKuEBYt7EJy9U0=";
+    url = "https://releases.multiviewer.app/v/2.12.0/1/96R-0C1s8UqDUXq5RCvEsGVBneRwcCF0/multiviewer_2.12.0_amd64.deb";
+    hash = "sha256-eppdmS5ZdZDwwSvMDB3TZbXbbns0NvlSbCj0ydnR36A=";
   };
 
   nativeBuildInputs = [
