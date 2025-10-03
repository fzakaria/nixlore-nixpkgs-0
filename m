From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sudo-rs: add adamcstephens as maintainer
Date: Fri, 03 Oct 2025 18:02:43 +0000
Message-ID: <448294.patch.6127ad465517@nixpkgs.nixlore.dev>
In-Reply-To: <448294@nixpkgs.nixlore.dev>
References: <448294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448294/commits/6127ad465517e9933ff0bbbfc6fbe27b261924ad
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sudo-rs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/su/sudo-rs/package.nix b/pkgs/by-name/su/sudo-rs/package.nix
index f46f6631a575..bcc9c9c8f80c 100644
--- a/pkgs/by-name/su/sudo-rs/package.nix
+++ b/pkgs/by-name/su/sudo-rs/package.nix
@@ -97,6 +97,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit
     ];
     maintainers = with lib.maintainers; [
+      adamcstephens
       nicoo
       rvdp
     ];
