From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] elephant: remove adamcstephens as maintainer
Date: Thu, 10 Sep 2026 01:35:15 +0000
Message-ID: <561779.patch.b7face9e0d8f@nixpkgs.nixlore.dev>
In-Reply-To: <561779@nixpkgs.nixlore.dev>
References: <561779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561779/commits/b7face9e0d8f2abb3ce3cb8bba0aaf3db257d0ef
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elephant/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/el/elephant/package.nix b/pkgs/by-name/el/elephant/package.nix
index b2e446a8e4ce..509e274d3c83 100644
--- a/pkgs/by-name/el/elephant/package.nix
+++ b/pkgs/by-name/el/elephant/package.nix
@@ -93,7 +93,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      adamcstephens
       saadndm
     ];
     mainProgram = "elephant";
