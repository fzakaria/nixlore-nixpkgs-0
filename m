From: "Percy Ma" <kecrily@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] github-copilot-app: 1.1.32 -> 1.4.3
Date: Mon, 23 Nov 2026 12:56:09 +0000
Message-ID: <592113.patch.c512c27f2e1e@nixpkgs.nixlore.dev>
In-Reply-To: <592113@nixpkgs.nixlore.dev>
References: <592113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592113/commits/c512c27f2e1eb1a8ab0894062dd241e3c0517c08
X-GitHub-Login: kecrily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-copilot-app/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/github-copilot-app/package.nix b/pkgs/by-name/gi/github-copilot-app/package.nix
index a231170516a5..056ece01545e 100644
--- a/pkgs/by-name/gi/github-copilot-app/package.nix
+++ b/pkgs/by-name/gi/github-copilot-app/package.nix
@@ -23,20 +23,20 @@
 
 let
   pname = "github-copilot-app";
-  version = "1.1.32";
+  version = "1.4.3";
 
   sources = {
     x86_64-linux = fetchurl {
       url = "https://github.com/github/app/releases/download/v${version}/GitHub-Copilot-linux-x64.deb";
-      hash = "sha256-bOfgGPjdn4TgKbnYHutfBd6u8j1U+WKhB0t3iRv/VBU=";
+      hash = "sha256-KIq/1ekQEVuZIRBBwK0+4Y75fHRIsicPY1ipC+miQ98=";
     };
     aarch64-linux = fetchurl {
       url = "https://github.com/github/app/releases/download/v${version}/GitHub-Copilot-linux-arm64.deb";
-      hash = "sha256-HRjyzwA99a7Pl+P6Iw6zYV6H6n5aLeH0MJgIlKYtoao=";
+      hash = "sha256-lhhsXgGNMGMi19Y4ewhPzeKbMk++By9ONgm1X/FlWpQ=";
     };
     aarch64-darwin = fetchurl {
       url = "https://github.com/github/app/releases/download/v${version}/GitHub-Copilot-darwin-arm64.dmg";
-      hash = "sha256-kXggAP7sFODF2N5CkepsaHLK6c9HOmtGBy8G9CgIf3c=";
+      hash = "sha256-WDtCKnO4sIg6YGafqwnabpn0Y+DZi7UYNK/grZuVgRk=";
     };
   };
 
