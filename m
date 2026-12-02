From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] docuseal: unbreak on darwin
Date: Wed, 02 Dec 2026 07:37:26 +0000
Message-ID: <596464.patch.b00062ee7eab@nixpkgs.nixlore.dev>
In-Reply-To: <596464@nixpkgs.nixlore.dev>
References: <596464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596464/commits/b00062ee7eabaac5b658de3c9cfaad5507fd5ba7
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/do/docuseal/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/do/docuseal/package.nix b/pkgs/by-name/do/docuseal/package.nix
index ce534fb0a0b2..871ce41c1e57 100644
--- a/pkgs/by-name/do/docuseal/package.nix
+++ b/pkgs/by-name/do/docuseal/package.nix
@@ -133,6 +133,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ stunkymonkey ];
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
