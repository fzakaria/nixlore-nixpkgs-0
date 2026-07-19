From: "Cyril Dettling" <cyril.dettling@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] aeroflare: apply review suggestion to use src.tag instead of version in changelog attribute
Date: Sun, 19 Jul 2026 18:01:42 +0000
Message-ID: <543567.patch.aae71f663dbe@nixpkgs.nixlore.dev>
In-Reply-To: <543567@nixpkgs.nixlore.dev>
References: <543567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543567/commits/aae71f663dbe5035cb29a8ab6158579e2684f1e3
X-GitHub-Login: ItzEmoji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nico Felbinger <26925347+felbinger@users.noreply.github.com>
---
 pkgs/by-name/ae/aeroflare/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aeroflare/package.nix b/pkgs/by-name/ae/aeroflare/package.nix
index f01d1ee4fe33..e41dc6c1b123 100644
--- a/pkgs/by-name/ae/aeroflare/package.nix
+++ b/pkgs/by-name/ae/aeroflare/package.nix
@@ -34,7 +34,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "OCI-based Nix-Binary-Cache written in Go";
     homepage = "https://github.com/itzemoji/aeroflare";
-    changelog = "https://github.com/itzemoji/aeroflare/blob/${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/itzemoji/aeroflare/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ itzemoji ];
