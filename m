From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] git-gone: Remove meta.changelog
Date: Tue, 28 Apr 2026 07:44:58 +0000
Message-ID: <514344.patch.0a91abb0c115@nixpkgs.nixlore.dev>
In-Reply-To: <514344@nixpkgs.nixlore.dev>
References: <514344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514344/commits/0a91abb0c115812dd5bc0d777d1e8e853206fa6e
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/gi/git-gone/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-gone/package.nix b/pkgs/by-name/gi/git-gone/package.nix
index 49218f56d3eb..bd6a6488e1ef 100644
--- a/pkgs/by-name/gi/git-gone/package.nix
+++ b/pkgs/by-name/gi/git-gone/package.nix
@@ -20,7 +20,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Cleanup stale Git branches of merge requests";
     homepage = "https://codeberg.org/swsnr/git-gone";
-    changelog = "https://codeberg.org/swsnr/git-gone/raw/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       cafkafk
