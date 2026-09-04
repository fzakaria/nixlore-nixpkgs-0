From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] egl-x11: 1.0.5 -> 1.0.6
Date: Fri, 04 Sep 2026 17:24:49 +0000
Message-ID: <559965.patch.dcb02bdec992@nixpkgs.nixlore.dev>
In-Reply-To: <559965@nixpkgs.nixlore.dev>
References: <559965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559965/commits/dcb02bdec9920255a4b211d47429f24ecaba7591
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eg/egl-x11/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eg/egl-x11/package.nix b/pkgs/by-name/eg/egl-x11/package.nix
index 28b5a8474e56..bf281fd3a01e 100644
--- a/pkgs/by-name/eg/egl-x11/package.nix
+++ b/pkgs/by-name/eg/egl-x11/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "egl-x11";
-  version = "1.0.5";
+  version = "1.0.6";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "egl-x11";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Sl/qc39H29wXsb5UYKGK7IciwTlbRBqA9omL2sgXpx0=";
+    hash = "sha256-7IJXGLLz0hE8iHiA3Dll8Q1WJzoJn7ObFX5D/ELoo6g=";
   };
 
   depsBuildBuild = [
