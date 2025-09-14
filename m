From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bingo: remove aaronjheng from maintainers
Date: Sun, 14 Sep 2025 13:28:12 +0000
Message-ID: <442905.patch.049f81d07516@nixpkgs.nixlore.dev>
In-Reply-To: <442905@nixpkgs.nixlore.dev>
References: <442905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442905/commits/049f81d075169cde7578f86238b06ad9a3a15817
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bingo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bingo/package.nix b/pkgs/by-name/bi/bingo/package.nix
index b5c7235b9367..3fae35e7114c 100644
--- a/pkgs/by-name/bi/bingo/package.nix
+++ b/pkgs/by-name/bi/bingo/package.nix
@@ -33,6 +33,6 @@ buildGoModule (finalAttrs: {
     mainProgram = "bingo";
     homepage = "https://github.com/bwplotka/bingo";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ aaronjheng ];
+    maintainers = with lib.maintainers; [ ];
   };
 })
