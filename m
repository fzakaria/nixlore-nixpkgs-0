From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fnox: add Br1ght0ne to maintainers
Date: Wed, 08 Jul 2026 14:52:09 +0000
Message-ID: <539638.patch.ccb60b25d59f@nixpkgs.nixlore.dev>
In-Reply-To: <539638@nixpkgs.nixlore.dev>
References: <539638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539638/commits/ccb60b25d59fe420ff5bf191ddb836cbfe8c46fe
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fn/fnox/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fn/fnox/package.nix b/pkgs/by-name/fn/fnox/package.nix
index 8097b7c9be09..35440e77bc14 100644
--- a/pkgs/by-name/fn/fnox/package.nix
+++ b/pkgs/by-name/fn/fnox/package.nix
@@ -50,7 +50,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/jdx/fnox";
     changelog = "https://github.com/jdx/fnox/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tiptenbrink ];
+    maintainers = with lib.maintainers; [
+      tiptenbrink
+      Br1ght0ne
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
