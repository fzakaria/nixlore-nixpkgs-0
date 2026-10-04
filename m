From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hakrawler: fix license
Date: Sun, 04 Oct 2026 09:54:46 +0000
Message-ID: <570108.patch.3ddc178e878d@nixpkgs.nixlore.dev>
In-Reply-To: <570108@nixpkgs.nixlore.dev>
References: <570108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570108/commits/3ddc178e878d9708a96c68b495c12186deee836e
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ha/hakrawler/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hakrawler/package.nix b/pkgs/by-name/ha/hakrawler/package.nix
index 2666e8d584b1..11f939a87e06 100644
--- a/pkgs/by-name/ha/hakrawler/package.nix
+++ b/pkgs/by-name/ha/hakrawler/package.nix
@@ -25,7 +25,7 @@ buildGoModule (finalAttrs: {
       Simple, fast web crawler designed for easy, quick discovery of endpoints
       and assets within a web application.
     '';
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
   };
 })
