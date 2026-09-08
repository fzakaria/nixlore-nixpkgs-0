From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kwok: add license
Date: Tue, 08 Sep 2026 19:19:39 +0000
Message-ID: <561389.patch.d649aff1e0ae@nixpkgs.nixlore.dev>
In-Reply-To: <561389@nixpkgs.nixlore.dev>
References: <561389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561389/commits/d649aff1e0ae9e5ee28900272283f94da1e0bcd9
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kw/kwok/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/kw/kwok/package.nix b/pkgs/by-name/kw/kwok/package.nix
index 7bdf9d996152..a1993e2f54fe 100644
--- a/pkgs/by-name/kw/kwok/package.nix
+++ b/pkgs/by-name/kw/kwok/package.nix
@@ -25,5 +25,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/kubernetes-sigs/kwok/releases/tag/v${finalAttrs.version}";
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    license = lib.licenses.asl20;
   };
 })
