From: "Stuart Mumford" <stuart@cadair.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orca-slicer: enable EGL for wxwidgets
Date: Fri, 03 Jul 2026 18:40:14 +0000
Message-ID: <538188.patch.c007e33c4b00@nixpkgs.nixlore.dev>
In-Reply-To: <538188@nixpkgs.nixlore.dev>
References: <538188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538188/commits/c007e33c4b00a05ef760ce8a1076a609a91c1a4e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9007b5bf53fb9b6e1ea5a542ff53d10d1cbf47a5)
---
 pkgs/by-name/or/orca-slicer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index c1880e18077a..78460fe2c247 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -51,7 +51,7 @@ let
       withCurl = true;
       withPrivateFonts = true;
       withWebKit = true;
-      withEGL = false;
+      withEGL = true;
     }).overrideAttrs
       (old: {
         buildInputs = old.buildInputs ++ [ libsecret ];
