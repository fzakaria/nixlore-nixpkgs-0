From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] swaylock-effects: add starryreverie to maintainer list
Date: Thu, 22 Oct 2026 11:25:41 +0000
Message-ID: <577293.patch.fef7c4e66fe1@nixpkgs.nixlore.dev>
In-Reply-To: <577293@nixpkgs.nixlore.dev>
References: <577293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577293/commits/fef7c4e66fe1d453db5a566bb6a8bac0b73fdef7
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaylock-effects/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swaylock-effects/package.nix b/pkgs/by-name/sw/swaylock-effects/package.nix
index fffa6e2620cf..4478a364fb11 100644
--- a/pkgs/by-name/sw/swaylock-effects/package.nix
+++ b/pkgs/by-name/sw/swaylock-effects/package.nix
@@ -63,6 +63,9 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs.src.meta) homepage;
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ gnxlxnxx ];
+    maintainers = with lib.maintainers; [
+      gnxlxnxx
+      starryreverie
+    ];
   };
 })
