From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svelte-language-server: 0.18.5 -> 0.18.6
Date: Tue, 10 Nov 2026 01:01:07 +0000
Message-ID: <585823.patch.1315534c38c7@nixpkgs.nixlore.dev>
In-Reply-To: <585823@nixpkgs.nixlore.dev>
References: <585823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585823/commits/1315534c38c71219c555b3915f9edd287caa780f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svelte-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svelte-language-server/package.nix b/pkgs/by-name/sv/svelte-language-server/package.nix
index 6805d90d319f..c1f1ee03967a 100644
--- a/pkgs/by-name/sv/svelte-language-server/package.nix
+++ b/pkgs/by-name/sv/svelte-language-server/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "svelte-language-server";
-  version = "0.18.5";
+  version = "0.18.6";
 
   src = fetchFromGitHub {
     owner = "sveltejs";
     repo = "language-tools";
     tag = "svelte-language-server@${finalAttrs.version}";
-    hash = "sha256-AJZj3dDvDG2PvT8YFRS0lEbnXckdZ1XX22j1phSc2Ig=";
+    hash = "sha256-UjNOWCKSFIyO4wAxlhY8wsnc3uxpnxDvQpEzjgT/M+A=";
   };
 
   pnpmWorkspaces = [ "svelte-language-server..." ];
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-8pamAQjd/UWN3URJNNwOKIm+rMIgSIJgjkQ5mHIEx+s=";
+    hash = "sha256-QVoU6z8ws9eazxqBj1Aa5oXYLB8JKdoCXy0ykRqWvMw=";
   };
 
   nativeBuildInputs = [
