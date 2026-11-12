From: "Samuel Cattini-Schultz" <syriiin@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bruno: add missing mimeTypes
Date: Thu, 12 Nov 2026 12:15:43 +0000
Message-ID: <587164.patch.f3fc6cab7b8e@nixpkgs.nixlore.dev>
In-Reply-To: <587164@nixpkgs.nixlore.dev>
References: <587164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587164/commits/f3fc6cab7b8e9938665c2a82f72114d845e09dd8
X-GitHub-Login: Syriiin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bruno/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index e7526e2c3448..71c691acccb2 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -59,6 +59,7 @@ buildNpmPackage rec {
       exec = "bruno %U";
       icon = "bruno";
       comment = "Opensource API Client for Exploring and Testing APIs";
+      mimeTypes = [ "x-scheme-handler/bruno" ];
       categories = [ "Development" ];
       startupWMClass = "Bruno";
     })
