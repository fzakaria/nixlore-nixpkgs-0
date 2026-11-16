From: "yarncat" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] sox_ng: add mainProgram entry
Date: Mon, 16 Nov 2026 14:53:54 +0000
Message-ID: <589054.patch.c3eeccc8c371@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/c3eeccc8c371988d07c5a6f24c2b3b8c04bb692f
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sox_ng/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/so/sox_ng/package.nix b/pkgs/by-name/so/sox_ng/package.nix
index d67babd1f256..fa70573834b9 100644
--- a/pkgs/by-name/so/sox_ng/package.nix
+++ b/pkgs/by-name/so/sox_ng/package.nix
@@ -113,5 +113,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ fpletz ];
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
+    mainProgram = "sox";
   };
 })
