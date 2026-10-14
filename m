From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiv: add riscv64-linux support
Date: Wed, 14 Oct 2026 05:17:07 +0000
Message-ID: <573895.patch.977e9e1b5cb9@nixpkgs.nixlore.dev>
In-Reply-To: <573895@nixpkgs.nixlore.dev>
References: <573895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573895/commits/977e9e1b5cb950150b07ca46c6fcebcb218ebcaf
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tiv/package.nix b/pkgs/by-name/ti/tiv/package.nix
index 5d474c66039d..31f6cd7d44b4 100644
--- a/pkgs/by-name/ti/tiv/package.nix
+++ b/pkgs/by-name/ti/tiv/package.nix
@@ -34,6 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "tiv";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ magnetophon ];
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
 })
