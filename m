From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] goredo: clarify license
Date: Thu, 04 Jun 2026 09:30:10 +0000
Message-ID: <527897.patch.bacddbaf1f3f@nixpkgs.nixlore.dev>
In-Reply-To: <527897@nixpkgs.nixlore.dev>
References: <527897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527897/commits/bacddbaf1f3f0822f05bb474cc37376cfdc40310
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all headers specify that only version 3 of GPL is compatible
---
 pkgs/by-name/go/goredo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goredo/package.nix b/pkgs/by-name/go/goredo/package.nix
index 43647269d1d6..b9e0adfd1548 100644
--- a/pkgs/by-name/go/goredo/package.nix
+++ b/pkgs/by-name/go/goredo/package.nix
@@ -65,7 +65,7 @@ buildGoModule (finalAttrs: {
     outputsToInstall = [ "out" ];
     description = "Makefile replacement that sucks less";
     homepage = "http://www.goredo.stargrave.org/";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.spacefrogg ];
   };
 })
