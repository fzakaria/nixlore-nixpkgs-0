From: "Alexandru Nechita" <alexandru.italia32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] backrest: add maintainer alexandru0-dev
Date: Tue, 17 Feb 2026 00:59:45 +0000
Message-ID: <491229.patch.3fbc081aa7ac@nixpkgs.nixlore.dev>
In-Reply-To: <491229@nixpkgs.nixlore.dev>
References: <491229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491229/commits/3fbc081aa7ac41bfb21577a66a9370db3b27ff08
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
