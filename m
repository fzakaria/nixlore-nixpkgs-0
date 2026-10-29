From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] swaylock-effects: add starryreverie to maintainer list
Date: Thu, 29 Oct 2026 01:02:29 +0000
Message-ID: <580329.patch.5d945ad1c4f4@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/5d945ad1c4f400635a947b311ad0b77e14f2f21c
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fef7c4e66fe1d453db5a566bb6a8bac0b73fdef7)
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
