From: "Percy Ma" <kecrily@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] github-copilot-app: 1.5.0 -> 1.6.2
Date: Mon, 23 Nov 2026 12:56:12 +0000
Message-ID: <592113.patch.a302eb906903@nixpkgs.nixlore.dev>
In-Reply-To: <592113@nixpkgs.nixlore.dev>
References: <592113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592113/commits/a302eb906903b47bf70bfcbfe4b03de0c96d6b04
X-GitHub-Login: kecrily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-copilot-app/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/github-copilot-app/package.nix b/pkgs/by-name/gi/github-copilot-app/package.nix
index 8fef82d8cb6f..38b514c9f43d 100644
--- a/pkgs/by-name/gi/github-copilot-app/package.nix
+++ b/pkgs/by-name/gi/github-copilot-app/package.nix
@@ -24,20 +24,20 @@
 
 let
   pname = "github-copilot-app";
-  version = "1.5.0";
+  version = "1.6.2";
 
   sources = {
     x86_64-linux = fetchurl {
       url = "https://github.com/github/app/releases/download/v${version}/GitHub-Copilot-linux-x64.deb";
-      hash = "sha256-R0tVgDreodeyjbIM/iXsUVhULqIll5W0S0nTOL+NMsM=";
+      hash = "sha256-lUgIqFGYnVYt2yOjRhKm7NUYlPRgFA1gEt1ZKUj2MRs=";
     };
     aarch64-linux = fetchurl {
       url = "https://github.com/github/app/releases/download/v${version}/GitHub-Copilot-linux-arm64.deb";
-      hash = "sha256-R//1Ukfaf/punAzTOscSFLWcwzlJk0+e9Eia4CU7MbU=";
+      hash = "sha256-vzCrBofMKuPGiQXWqLIDxk/822YgIejfxoi+oJS16Yk=";
     };
     aarch64-darwin = fetchurl {
       url = "https://github.com/github/app/releases/download/v${version}/GitHub-Copilot-darwin-arm64.dmg";
-      hash = "sha256-b3y0VuALeEnhnxBxwF0trWTYLbfpUOBWoBjdiTS/fHA=";
+      hash = "sha256-OspWidvc/9rsHzpNvXZU+QM2ZLeblb0LUoxrFoZgiQI=";
     };
   };
 
