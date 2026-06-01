From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fence: update upstream repo url
Date: Mon, 01 Jun 2026 16:18:11 +0000
Message-ID: <526767.patch.c94da05fe469@nixpkgs.nixlore.dev>
In-Reply-To: <526767@nixpkgs.nixlore.dev>
References: <526767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526767/commits/c94da05fe469a845461ae503894fad568abeb2a6
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project moved from a private repo to an organization
---
 pkgs/by-name/fe/fence/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/fence/package.nix b/pkgs/by-name/fe/fence/package.nix
index 0117cf7bdc43..a708294fb67e 100644
--- a/pkgs/by-name/fe/fence/package.nix
+++ b/pkgs/by-name/fe/fence/package.nix
@@ -17,7 +17,7 @@ buildGoModule (finalAttrs: {
   version = "0.1.58";
 
   src = fetchFromGitHub {
-    owner = "jy-tan";
+    owner = "fencesandbox";
     repo = "fence";
     tag = "v${finalAttrs.version}";
     hash = "sha256-ACe3N4bXYJW6QDQHtRChFWOTXTZTbEUbZ4d8cuFRqMY=";
