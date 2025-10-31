From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-tiny-icons: unstable-2023-11-06 -> 0-unstable-2025-10-30
Date: Fri, 31 Oct 2025 13:49:33 +0000
Message-ID: <457246.patch.8f227144a695@nixpkgs.nixlore.dev>
In-Reply-To: <457246@nixpkgs.nixlore.dev>
References: <457246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457246/commits/8f227144a695162d36f8e18f0262c9ae32becf99
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/super-tiny-icons/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/super-tiny-icons/package.nix b/pkgs/by-name/su/super-tiny-icons/package.nix
index 5e1d283264f7..d1dd4eca5722 100644
--- a/pkgs/by-name/su/super-tiny-icons/package.nix
+++ b/pkgs/by-name/su/super-tiny-icons/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "super-tiny-icons";
-  version = "unstable-2023-11-06";
+  version = "0-unstable-2025-10-30";
 
   src = fetchFromGitHub {
     owner = "edent";
     repo = "SuperTinyIcons";
-    rev = "888f449af8fb8df93241204e99fece85b9d225a5";
-    hash = "sha256-L/7CEvG0NPbF8+ysiEHPiPnCMAW3cUu/e3XwtatRdbg=";
+    rev = "621ddf6c231d142cccaa411c3c29001404550624";
+    hash = "sha256-qx3Z64id5kv/OrfEqI77ovGf2X4uHt6wlZrlUo8Nnb0=";
   };
 
   installPhase = ''
