From: "Ivan Berlin" <me@godmod.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jitsi-excalidraw: 21 -> 2026.3.0
Date: Mon, 03 Aug 2026 02:56:35 +0000
Message-ID: <548653.patch.769d8b801d35@nixpkgs.nixlore.dev>
In-Reply-To: <548653@nixpkgs.nixlore.dev>
References: <548653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548653/commits/769d8b801d359c23194624301b8b32c30d554f3f
X-GitHub-Login: g0dm0d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jitsi-excalidraw/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ji/jitsi-excalidraw/package.nix b/pkgs/by-name/ji/jitsi-excalidraw/package.nix
index 970e69823190..cc9db60dce8f 100644
--- a/pkgs/by-name/ji/jitsi-excalidraw/package.nix
+++ b/pkgs/by-name/ji/jitsi-excalidraw/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage rec {
   pname = "jitsi-excalidraw-backend";
-  version = "21";
+  version = "2026.3.0";
 
   src = fetchFromGitHub {
     owner = "jitsi";
     repo = "excalidraw-backend";
-    rev = "x${version}";
-    hash = "sha256-52LU5I2pNjSb9+nJjiczp/dLWRTwQDC+thyGXBvkBBA=";
+    rev = version;
+    hash = "sha256-ji5qSnT/FNHEDm6v8Fw9SW3N9RzEr2AbeQq+PNehZGo=";
   };
 
-  npmDepsHash = "sha256-BJqjaqTeg5i+ECGMuiBYVToK2i2XCOVP9yeDFz6nP4k=";
+  npmDepsHash = "sha256-lOytyKRu7kh3UcUkbEEErntqb7aUzULK1SfQrCvvIBw=";
 
   nativeBuildInputs = [ python3 ];
 
