From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cagebreak: 3.1.0 -> 3.2.0
Date: Tue, 20 Oct 2026 01:39:23 +0000
Message-ID: <576191.patch.f8c49a511194@nixpkgs.nixlore.dev>
In-Reply-To: <576191@nixpkgs.nixlore.dev>
References: <576191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576191/commits/f8c49a5111948e84d3e3e8a61c0fc3752f498926
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cagebreak/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cagebreak/package.nix b/pkgs/by-name/ca/cagebreak/package.nix
index d03c06c39067..ebf1790c89d6 100644
--- a/pkgs/by-name/ca/cagebreak/package.nix
+++ b/pkgs/by-name/ca/cagebreak/package.nix
@@ -24,18 +24,18 @@
   wayland-scanner,
   withXwayland ? true,
   xwayland,
-  wlroots_0_19,
+  wlroots_0_20,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cagebreak";
-  version = "3.1.0";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "project-repo";
     repo = "cagebreak";
     tag = finalAttrs.version;
-    hash = "sha256-ADRtfzmn8DmDNbiJO3WbhQZiriJoUAG2TxPmx+RwPXE=";
+    hash = "sha256-N8FNVZXugRKS+yeU53oAYxE7mm83PCIOLivOHnuB5tI=";
   };
 
   nativeBuildInputs = [
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     systemdLibs
     wayland
     wayland-protocols
-    wlroots_0_19
+    wlroots_0_20
   ];
 
   mesonFlags = [
