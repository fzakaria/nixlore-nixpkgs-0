From: "rczb" <rc-zb@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newlisp: mark as broken
Date: Fri, 02 Jan 2026 14:45:00 +0000
Message-ID: <476249.patch.ed4776f273b9@nixpkgs.nixlore.dev>
In-Reply-To: <476249@nixpkgs.nixlore.dev>
References: <476249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476249/commits/ed4776f273b9f4ba3e11dd7748a98d0c36f29827
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newlisp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/newlisp/package.nix b/pkgs/by-name/ne/newlisp/package.nix
index a1d4f0682593..9ed7eeb45016 100644
--- a/pkgs/by-name/ne/newlisp/package.nix
+++ b/pkgs/by-name/ne/newlisp/package.nix
@@ -43,5 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ rc-zb ];
     mainProgram = "newlisp";
     platforms = lib.platforms.all;
+    broken = true;
   };
 })
