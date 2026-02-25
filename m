From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knobkraft-orm: 2.7.2 -> 2.10.2
Date: Wed, 25 Feb 2026 02:03:42 +0000
Message-ID: <493880.patch.3464f741d0f5@nixpkgs.nixlore.dev>
In-Reply-To: <493880@nixpkgs.nixlore.dev>
References: <493880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493880/commits/3464f741d0f52835a956d31c82bca0d3d6cd594c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knobkraft-orm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kn/knobkraft-orm/package.nix b/pkgs/by-name/kn/knobkraft-orm/package.nix
index f7b000d1c12f..4ee908e1bd06 100644
--- a/pkgs/by-name/kn/knobkraft-orm/package.nix
+++ b/pkgs/by-name/kn/knobkraft-orm/package.nix
@@ -38,14 +38,14 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "KnobKraft-orm";
 
-  version = "2.7.2";
+  version = "2.10.2";
 
   src = fetchFromGitHub {
     owner = "christofmuc";
     repo = "knobkraft-orm";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-1mPeiey0hbJmg5k9R06wnDIGDDxbOfRixQ0zoFa4zYA=";
+    hash = "sha256-gtkFdaPI9y75jXTBX7cU/kmc2SWfIlenl5q7XtozRcA=";
   };
 
   nativeBuildInputs = [
