From: "saylesss88" <saylesss87@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdbook-rss-feed: add the creator as co-maintainer
Date: Mon, 28 Sep 2026 22:23:22 +0000
Message-ID: <568042.patch.32490a192c62@nixpkgs.nixlore.dev>
In-Reply-To: <568042@nixpkgs.nixlore.dev>
References: <568042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568042/commits/32490a192c62d98cb71e138434f1f767b8327700
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-rss-feed/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/md/mdbook-rss-feed/package.nix b/pkgs/by-name/md/mdbook-rss-feed/package.nix
index 3d7b85e20ea6..b6c89e011da6 100644
--- a/pkgs/by-name/md/mdbook-rss-feed/package.nix
+++ b/pkgs/by-name/md/mdbook-rss-feed/package.nix
@@ -38,6 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       matthiasbeyer
+      saylesss88
       pinage404
     ];
     mainProgram = "mdbook-rss-feed";
