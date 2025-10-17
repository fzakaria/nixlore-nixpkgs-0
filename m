From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rmg: 0.8.5 -> 0.8.6
Date: Fri, 17 Oct 2025 08:34:02 +0000
Message-ID: <452863.patch.bc65fd93fa35@nixpkgs.nixlore.dev>
In-Reply-To: <452863@nixpkgs.nixlore.dev>
References: <452863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452863/commits/bc65fd93fa35a78dee5afc18ea763280a6e8c526
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Rosalie241/RMG/releases/tag/v0.8.6
---
 pkgs/by-name/rm/rmg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rm/rmg/package.nix b/pkgs/by-name/rm/rmg/package.nix
index 7e3735041934..ca0653754339 100644
--- a/pkgs/by-name/rm/rmg/package.nix
+++ b/pkgs/by-name/rm/rmg/package.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rmg";
-  version = "0.8.5";
+  version = "0.8.6";
 
   src = fetchFromGitHub {
     owner = "Rosalie241";
     repo = "RMG";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LVOve6V/uQQCyDzkLM2pt2tz8/n2n557miYnKH3lJZQ=";
+    hash = "sha256-BeUpoO7KgVGHz1S2Jz+xG5Buk1W/RrwrjxXvycnEUko=";
   };
 
   nativeBuildInputs = [
