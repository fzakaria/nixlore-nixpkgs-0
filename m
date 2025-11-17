From: "CherryKitten" <sammy@cherrykitten.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gotosocial: add cherrykitten to maintainers
Date: Mon, 17 Nov 2025 16:33:07 +0000
Message-ID: <462615.patch.4a07060d0c57@nixpkgs.nixlore.dev>
In-Reply-To: <462615@nixpkgs.nixlore.dev>
References: <462615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462615/commits/4a07060d0c579984da886be3b3bd499bfcedf4ea
X-GitHub-Login: CherryKitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotosocial/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gotosocial/package.nix b/pkgs/by-name/go/gotosocial/package.nix
index ae3a8ed65679..a89d164c6130 100644
--- a/pkgs/by-name/go/gotosocial/package.nix
+++ b/pkgs/by-name/go/gotosocial/package.nix
@@ -73,7 +73,10 @@ buildGo124Module rec {
       advertised to! A light-weight alternative to Mastodon
       and Pleroma, with support for clients!
     '';
-    maintainers = with lib.maintainers; [ blakesmith ];
+    maintainers = with lib.maintainers; [
+      blakesmith
+      cherrykitten
+    ];
     license = lib.licenses.agpl3Only;
   };
 }
