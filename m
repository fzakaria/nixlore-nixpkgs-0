From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] walker: remove adamcstephens as maintainer
Date: Thu, 10 Sep 2026 01:35:19 +0000
Message-ID: <561779.patch.c532ea7ea4d1@nixpkgs.nixlore.dev>
In-Reply-To: <561779@nixpkgs.nixlore.dev>
References: <561779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561779/commits/c532ea7ea4d10914de76bfc66b36a90207ce21df
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/walker/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wa/walker/package.nix b/pkgs/by-name/wa/walker/package.nix
index 1387775fd3f3..9b2f3a80364d 100644
--- a/pkgs/by-name/wa/walker/package.nix
+++ b/pkgs/by-name/wa/walker/package.nix
@@ -64,7 +64,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      adamcstephens
       donovanglover
       saadndm
     ];
