From: "Prathik" <prathik94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] swytch: remove redundant -w flag
Date: Mon, 26 Oct 2026 18:21:02 +0000
Message-ID: <579327.patch.c30f36c0c24a@nixpkgs.nixlore.dev>
In-Reply-To: <579327@nixpkgs.nixlore.dev>
References: <579327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579327/commits/c30f36c0c24a43c3a3a1a6fad9cc4c488078ac85
X-GitHub-Login: pk82869
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swytch/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sw/swytch/package.nix b/pkgs/by-name/sw/swytch/package.nix
index f61bcca1d7dc..15b2449a7344 100644
--- a/pkgs/by-name/sw/swytch/package.nix
+++ b/pkgs/by-name/sw/swytch/package.nix
@@ -24,7 +24,6 @@ buildGoLatestModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
     "-X=main.Version=${finalAttrs.version}"
   ];
 
