From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rink: add keysmashes to maintainers
Date: Wed, 03 Jun 2026 16:31:12 +0000
Message-ID: <527652.patch.df320ab8eaaa@nixpkgs.nixlore.dev>
In-Reply-To: <527652@nixpkgs.nixlore.dev>
References: <527652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527652/commits/df320ab8eaaa53e12514cf2bd21d363a52b72c57
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rink/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ri/rink/package.nix b/pkgs/by-name/ri/rink/package.nix
index 7048b12c028a..6a7e5ba16062 100644
--- a/pkgs/by-name/ri/rink/package.nix
+++ b/pkgs/by-name/ri/rink/package.nix
@@ -64,6 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [
       sb0
+      keysmashes
     ];
   };
 })
