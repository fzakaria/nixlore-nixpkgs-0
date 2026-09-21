From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnote: fix license
Date: Mon, 21 Sep 2026 10:11:23 +0000
Message-ID: <565483.patch.0a77eab0a9ef@nixpkgs.nixlore.dev>
In-Reply-To: <565483@nixpkgs.nixlore.dev>
References: <565483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565483/commits/0a77eab0a9efbe70c5bf2dc86f94978a9a804281
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/dn/dnote/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/dn/dnote/package.nix b/pkgs/by-name/dn/dnote/package.nix
index 2a4e15380060..cf4baf62e0a1 100644
--- a/pkgs/by-name/dn/dnote/package.nix
+++ b/pkgs/by-name/dn/dnote/package.nix
@@ -128,9 +128,6 @@ buildGoModule rec {
     changelog = "https://github.com/dnote/dnote/blob/cli-v${version}/CHANGELOG.md";
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ bot-wxt1221 ];
-    license = with lib.licenses; [
-      gpl3Only
-      agpl3Only
-    ];
+    license = lib.licenses.asl20;
   };
 }
