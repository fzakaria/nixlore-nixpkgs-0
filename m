From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] pinsel: use lua5_5
Date: Tue, 06 Oct 2026 00:30:06 +0000
Message-ID: <570680.patch.050b3bbe3ee4@nixpkgs.nixlore.dev>
In-Reply-To: <570680@nixpkgs.nixlore.dev>
References: <570680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570680/commits/050b3bbe3ee4304297b113c1572e463570e87b07
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/pi/pinsel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pinsel/package.nix b/pkgs/by-name/pi/pinsel/package.nix
index c463ed8d91ac..11e22427eea5 100644
--- a/pkgs/by-name/pi/pinsel/package.nix
+++ b/pkgs/by-name/pi/pinsel/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   gtk3,
-  lua,
+  lua5_5,
   glib,
 }:
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    lua
+    lua5_5
     gtk3
   ];
 
