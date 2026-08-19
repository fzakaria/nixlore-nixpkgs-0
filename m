From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitter: 0-unstable-2026-07-11 -> 0-unstable-2026-10-10
Date: Wed, 19 Aug 2026 15:16:34 +0000
Message-ID: <554340.patch.ad6e9c655fb5@nixpkgs.nixlore.dev>
In-Reply-To: <554340@nixpkgs.nixlore.dev>
References: <554340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554340/commits/ad6e9c655fb5a466a1e958f57f8aca583e38128f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nitter/package.nix b/pkgs/by-name/ni/nitter/package.nix
index 2da1b0e2222c..1ef220314b72 100644
--- a/pkgs/by-name/ni/nitter/package.nix
+++ b/pkgs/by-name/ni/nitter/package.nix
@@ -10,13 +10,13 @@
 buildNimPackage (
   finalAttrs: prevAttrs: {
     pname = "nitter";
-    version = "0-unstable-2026-07-11";
+    version = "0-unstable-2026-10-10";
 
     src = fetchFromGitHub {
       owner = "zedeus";
       repo = "nitter";
-      rev = "3bc78801b39f0a98f1a424da3f60c4aa60c7025a";
-      hash = "sha256-v+1IkabSbSOf05eAAcw0bPqaujbLtsnDhQZOR1lHAyg=";
+      rev = "145ca9eb68d195a74598ae39a4d6da002b252c38";
+      hash = "sha256-ytrj4Ew5y97woGQH47Yr87xUigjI01bE70E2pKm8rsg=";
     };
 
     lockFile = ./lock.json;
