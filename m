From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shogihome: add iedame to maintainers
Date: Sun, 22 Nov 2026 13:03:25 +0000
Message-ID: <591725.patch.7be1c8e27378@nixpkgs.nixlore.dev>
In-Reply-To: <591725@nixpkgs.nixlore.dev>
References: <591725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591725/commits/7be1c8e27378f42c97878dddd812efff8be07462
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit f51ab2ef2c4724bac187536d98e8c23cb7b3e7ad)
---
 pkgs/by-name/sh/shogihome/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
index c6e8ffae3ed8..499e3c484cea 100644
--- a/pkgs/by-name/sh/shogihome/package.nix
+++ b/pkgs/by-name/sh/shogihome/package.nix
@@ -180,6 +180,7 @@ buildNpmPackage (finalAttrs: {
         asl20 # for icons
       ];
     maintainers = with lib.maintainers; [
+      iedame
       kachick
     ];
     mainProgram = "shogihome";
