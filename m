From: "Hugo Renard" <hugo.renard@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] listmonk: add hougo as maintainer
Date: Thu, 24 Jul 2025 14:17:16 +0000
Message-ID: <428070.patch.77dec6075fa7@nixpkgs.nixlore.dev>
In-Reply-To: <428070@nixpkgs.nixlore.dev>
References: <428070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428070/commits/77dec6075fa70af327fbe246712167ffe579968f
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/listmonk/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/listmonk/package.nix b/pkgs/by-name/li/listmonk/package.nix
index d38bf8d2fbc8..5fb2751d1412 100644
--- a/pkgs/by-name/li/listmonk/package.nix
+++ b/pkgs/by-name/li/listmonk/package.nix
@@ -72,7 +72,10 @@ buildGoModule (finalAttrs: {
     mainProgram = "listmonk";
     homepage = "https://github.com/knadh/listmonk";
     changelog = "https://github.com/knadh/listmonk/releases/tag/v${finalAttrs.version}";
-    maintainers = with lib.maintainers; [ raitobezarius ];
+    maintainers = with lib.maintainers; [
+      raitobezarius
+      hougo
+    ];
     license = lib.licenses.agpl3Only;
   };
 })
