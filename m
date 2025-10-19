From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ksh: set mainProgram
Date: Sun, 19 Oct 2025 03:09:20 +0000
Message-ID: <453409.patch.8a3224679d52@nixpkgs.nixlore.dev>
In-Reply-To: <453409@nixpkgs.nixlore.dev>
References: <453409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453409/commits/8a3224679d5286371a3e82a5d6f43aafbd44c642
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ks/ksh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ks/ksh/package.nix b/pkgs/by-name/ks/ksh/package.nix
index 86f06ae20266..b0780eebc8c1 100644
--- a/pkgs/by-name/ks/ksh/package.nix
+++ b/pkgs/by-name/ks/ksh/package.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/att/ast";
     license = lib.licenses.cpl10;
     maintainers = with lib.maintainers; [ sigmanificient ];
+    mainProgram = "ksh";
     platforms = lib.platforms.all;
   };
 
