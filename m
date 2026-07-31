From: "Simon Shine" <simon@simonshine.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betterleaks: add sshine as maintainer
Date: Fri, 31 Jul 2026 21:06:05 +0000
Message-ID: <547899.patch.016d8b0f2bfe@nixpkgs.nixlore.dev>
In-Reply-To: <547899@nixpkgs.nixlore.dev>
References: <547899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547899/commits/016d8b0f2bfef24863b4f27b44872935e3a25a97
X-GitHub-Login: sshine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betterleaks/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/be/betterleaks/package.nix b/pkgs/by-name/be/betterleaks/package.nix
index 327f4de33041..d5624ec8db68 100644
--- a/pkgs/by-name/be/betterleaks/package.nix
+++ b/pkgs/by-name/be/betterleaks/package.nix
@@ -59,6 +59,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       kachick
+      sshine
     ];
     mainProgram = "betterleaks";
   };
