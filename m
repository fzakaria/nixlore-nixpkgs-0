From: "Summer Tea" <zestypurple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] freecad: add acuteaangle to maintainers
Date: Thu, 13 Aug 2026 08:04:24 +0000
Message-ID: <552174.patch.a43caec1cd09@nixpkgs.nixlore.dev>
In-Reply-To: <552174@nixpkgs.nixlore.dev>
References: <552174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552174/commits/a43caec1cd0971f3d293ef7b1a12018308298ec3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this program and am subscribed to releases and security alerts
upstream; I'd be happy to assist in keeping this up to date and tested :)

(cherry picked from commit d9ec8ea40b4242164756360fc7720a7e71e357b4)
---
 pkgs/by-name/fr/freecad/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 4344c541dd0d..3511cebc57e5 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -200,6 +200,7 @@ freecad-utils.makeCustomizable (
       maintainers = with lib.maintainers; [
         srounce
         grimmauld
+        acuteaangle
       ];
       platforms = lib.platforms.linux;
       mainProgram = "freecad";
