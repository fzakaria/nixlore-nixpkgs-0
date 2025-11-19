From: "CherryKitten" <sammy@cherrykitten.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gotosocial: add cherrykitten to maintainers
Date: Wed, 19 Nov 2025 10:29:55 +0000
Message-ID: <463144.patch.cda156cf614a@nixpkgs.nixlore.dev>
In-Reply-To: <463144@nixpkgs.nixlore.dev>
References: <463144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463144/commits/cda156cf614a4eb43acc2fb8576938c705af8c50
X-GitHub-Login: CherryKitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4a07060d0c579984da886be3b3bd499bfcedf4ea)
---
 pkgs/by-name/go/gotosocial/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gotosocial/package.nix b/pkgs/by-name/go/gotosocial/package.nix
index 3b405be17c42..a9222e2e9d9d 100644
--- a/pkgs/by-name/go/gotosocial/package.nix
+++ b/pkgs/by-name/go/gotosocial/package.nix
@@ -73,7 +73,10 @@ buildGoModule rec {
       advertised to! A light-weight alternative to Mastodon
       and Pleroma, with support for clients!
     '';
-    maintainers = with maintainers; [ blakesmith ];
-    license = licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      blakesmith
+      cherrykitten
+    ];
+    license = lib.licenses.agpl3Only;
   };
 }
