From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shogihome: add iedame to maintainers
Date: Fri, 20 Nov 2026 10:53:40 +0000
Message-ID: <590812.patch.f51ab2ef2c47@nixpkgs.nixlore.dev>
In-Reply-To: <590812@nixpkgs.nixlore.dev>
References: <590812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590812/commits/f51ab2ef2c4724bac187536d98e8c23cb7b3e7ad
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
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
