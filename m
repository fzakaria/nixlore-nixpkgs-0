From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gforth: Add rafaelrc as maintainer
Date: Sun, 01 Mar 2026 22:45:05 +0000
Message-ID: <495636.patch.a7aa6a06a090@nixpkgs.nixlore.dev>
In-Reply-To: <495636@nixpkgs.nixlore.dev>
References: <495636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495636/commits/a7aa6a06a0907bd74f849e9a1c0a841c3b81ca4a
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gforth/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gf/gforth/package.nix b/pkgs/by-name/gf/gforth/package.nix
index db1e2d5f37e8..874841ff5a13 100644
--- a/pkgs/by-name/gf/gforth/package.nix
+++ b/pkgs/by-name/gf/gforth/package.nix
@@ -65,5 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     broken = stdenv.hostPlatform.isDarwin;
     platforms = lib.platforms.all;
     mainProgram = "gforth";
+    maintainers = with lib.maintainers; [ rafaelrc ];
   };
 })
