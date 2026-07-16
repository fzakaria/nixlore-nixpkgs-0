From: "Niklas Thorild" <niklas@thorild.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qidi-studio: 2.07.01.57 -> 2.07.02.10
Date: Thu, 16 Jul 2026 09:54:07 +0000
Message-ID: <542519.patch.4294f68c7f02@nixpkgs.nixlore.dev>
In-Reply-To: <542519@nixpkgs.nixlore.dev>
References: <542519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542519/commits/4294f68c7f0212316a15168a7dc08f5ed8fc0bc0
X-GitHub-Login: niklasthorild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qi/qidi-studio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qi/qidi-studio/package.nix b/pkgs/by-name/qi/qidi-studio/package.nix
index c45e9637967d..742ec7d2fa8a 100644
--- a/pkgs/by-name/qi/qidi-studio/package.nix
+++ b/pkgs/by-name/qi/qidi-studio/package.nix
@@ -7,11 +7,11 @@
 }:
 let
   pname = "qidi-studio";
-  version = "2.07.01.57";
+  version = "2.07.02.10";
 
   src = fetchurl {
     url = "https://github.com/QIDITECH/QIDIStudio/releases/download/v${version}/QIDIStudio_v0${version}_Ubuntu24.AppImage";
-    hash = "sha256-hMkA8rlMOzV1t4aEi3KLrgeWUIgO+CVjwIM6mwM8pGA=";
+    hash = "sha256-Ei5PV/XRWtCMlXF07AJu9UWplSr+8GdwAFvXwDE3TpM=";
   };
 
   appimageContents = appimageTools.extract {
