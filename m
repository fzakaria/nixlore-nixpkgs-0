From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gemini-cli: remove `_4evy` as maintainer
Date: Sun, 23 Aug 2026 23:28:21 +0000
Message-ID: <555895.patch.2868078aac55@nixpkgs.nixlore.dev>
In-Reply-To: <555895@nixpkgs.nixlore.dev>
References: <555895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555895/commits/2868078aac5526fcda05a5deefd0014ac00c761c
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemini-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
index 42b3bb668fab..76b84150f64b 100644
--- a/pkgs/by-name/ge/gemini-cli/package.nix
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -125,7 +125,6 @@ buildNpmPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       brantes
       xiaoxiangmoe
-      _4evy
       caverav
     ];
     platforms = lib.platforms.all;
