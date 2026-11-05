From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] galene: fix changelog URL
Date: Thu, 05 Nov 2026 14:01:57 +0000
Message-ID: <583622.patch.be2d802f6ad1@nixpkgs.nixlore.dev>
In-Reply-To: <583622@nixpkgs.nixlore.dev>
References: <583622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583622/commits/be2d802f6ad1ea7907e2988955ae0098b247b7ed
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b0436caee07f94a2567842def7fad4ce11464bc8)
---
 pkgs/by-name/ga/galene/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/galene/package.nix b/pkgs/by-name/ga/galene/package.nix
index c4fcffc2c263..ae7897699aa3 100644
--- a/pkgs/by-name/ga/galene/package.nix
+++ b/pkgs/by-name/ga/galene/package.nix
@@ -45,7 +45,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Videoconferencing server that is easy to deploy, written in Go";
     homepage = "https://github.com/jech/galene";
-    changelog = "https://github.com/jech/galene/raw/${finalAttrs.src.tag}/CHANGES";
+    changelog = "https://github.com/jech/galene/blob/${finalAttrs.src.tag}/CHANGES";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     teams = [ lib.teams.ngi ];
