From: "Alexandru Nechita" <alexandru.italia32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] backrest: add maintainer alexandru0-dev
Date: Sun, 21 Jun 2026 15:01:57 +0000
Message-ID: <533942.patch.bce6a90d3f4a@nixpkgs.nixlore.dev>
In-Reply-To: <533942@nixpkgs.nixlore.dev>
References: <533942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533942/commits/bce6a90d3f4a55c583a4c904250a0b76a2222541
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3fbc081aa7ac41bfb21577a66a9370db3b27ff08)
---
 pkgs/by-name/ba/backrest/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
index 5812ccbe6e70..a0b2e6758e24 100644
--- a/pkgs/by-name/ba/backrest/package.nix
+++ b/pkgs/by-name/ba/backrest/package.nix
@@ -188,7 +188,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/garethgeorge/backrest";
     changelog = "https://github.com/garethgeorge/backrest/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = with lib.maintainers; [
+      iedame
+      alexandru0-dev
+    ];
     mainProgram = "backrest";
     platforms = lib.platforms.unix;
   };
