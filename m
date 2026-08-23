From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gemini-cli: remove inactive maintainer
Date: Sun, 23 Aug 2026 23:31:09 +0000
Message-ID: <555897.patch.92b00f40a71e@nixpkgs.nixlore.dev>
In-Reply-To: <555897@nixpkgs.nixlore.dev>
References: <555897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555897/commits/92b00f40a71ee41ab199e8a53af97391fda7b99e
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last nixpkgs interaction for brantes (pedrobrantes) was on 2026-02-15:
https://github.com/NixOS/nixpkgs/pull/490825#pullrequestreview-3805606033
---
 pkgs/by-name/ge/gemini-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
index 42b3bb668fab..25f08c9bc216 100644
--- a/pkgs/by-name/ge/gemini-cli/package.nix
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -123,7 +123,6 @@ buildNpmPackage (finalAttrs: {
       ];
     };
     maintainers = with lib.maintainers; [
-      brantes
       xiaoxiangmoe
       _4evy
       caverav
