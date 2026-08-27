From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayfreeze: 0.2.0 -> 0.2.1
Date: Thu, 27 Aug 2026 23:06:15 +0000
Message-ID: <557195.patch.d2450a6544de@nixpkgs.nixlore.dev>
In-Reply-To: <557195@nixpkgs.nixlore.dev>
References: <557195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557195/commits/d2450a6544de4e68a11807b8216214b4580307f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayfreeze/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wayfreeze/package.nix b/pkgs/by-name/wa/wayfreeze/package.nix
index de0dd2587599..0d8b6dfde26d 100644
--- a/pkgs/by-name/wa/wayfreeze/package.nix
+++ b/pkgs/by-name/wa/wayfreeze/package.nix
@@ -8,18 +8,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wayfreeze";
-  version = "0.2.0";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "Jappie3";
     repo = "wayfreeze";
     tag = finalAttrs.version;
-    hash = "sha256-jz77zWCUUcXiLdCQpta1b1dlEZaahkhYfhnHUa/Zk2A=";
+    hash = "sha256-CCtf2P3NxbUHiky/ngrojGbcbALonIIwwFVj61JEG6c=";
   };
 
   passthru.updateScript = nix-update-script { };
 
-  cargoHash = "sha256-cofOfaCDKjVpXJHqXiqz2PSIiscYIzCQI2tm5EdWRvE=";
+  cargoHash = "sha256-pB314ytkSOxPIv24urNfMbyq3KfYs3MOmivicq267/c=";
 
   buildInputs = [
     libxkbcommon
