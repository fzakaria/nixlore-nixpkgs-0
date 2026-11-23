From: "Percy Ma" <kecrily@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] github-copilot-app: 1.4.3 -> 1.5.0
Date: Mon, 23 Nov 2026 12:56:11 +0000
Message-ID: <592113.patch.618bd148059e@nixpkgs.nixlore.dev>
In-Reply-To: <592113@nixpkgs.nixlore.dev>
References: <592113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592113/commits/618bd148059ed77830ae7b0ae32840710ee5a144
X-GitHub-Login: kecrily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-copilot-app/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/github-copilot-app/package.nix b/pkgs/by-name/gi/github-copilot-app/package.nix
index e1d8d285f2e0..8fef82d8cb6f 100644
--- a/pkgs/by-name/gi/github-copilot-app/package.nix
+++ b/pkgs/by-name/gi/github-copilot-app/package.nix
@@ -24,20 +24,20 @@
 
 let
   pname = "github-copilot-app";
-  version = "1.4.3";
+  version = "1.5.0";
 
   sources = {
     x86_64-linux = fetchurl {
       url = "https://github.com/github/app/releases/download/v${version}/GitHub-Copilot-linux-x64.deb";
-      hash = "sha256-KIq/1ekQEVuZIRBBwK0+4Y75fHRIsicPY1ipC+miQ98=";
+      hash = "sha256-R0tVgDreodeyjbIM/iXsUVhULqIll5W0S0nTOL+NMsM=";
     };
     aarch64-linux = fetchurl {
       url = "https://github.com/github/app/releases/download/v${version}/GitHub-Copilot-linux-arm64.deb";
-      hash = "sha256-lhhsXgGNMGMi19Y4ewhPzeKbMk++By9ONgm1X/FlWpQ=";
+      hash = "sha256-R//1Ukfaf/punAzTOscSFLWcwzlJk0+e9Eia4CU7MbU=";
     };
     aarch64-darwin = fetchurl {
       url = "https://github.com/github/app/releases/download/v${version}/GitHub-Copilot-darwin-arm64.dmg";
-      hash = "sha256-WDtCKnO4sIg6YGafqwnabpn0Y+DZi7UYNK/grZuVgRk=";
+      hash = "sha256-b3y0VuALeEnhnxBxwF0trWTYLbfpUOBWoBjdiTS/fHA=";
     };
   };
 
