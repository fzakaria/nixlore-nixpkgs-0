From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastp: add riscv64-linux support
Date: Sun, 18 Oct 2026 19:26:54 +0000
Message-ID: <575723.patch.13dafd8881a8@nixpkgs.nixlore.dev>
In-Reply-To: <575723@nixpkgs.nixlore.dev>
References: <575723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575723/commits/13dafd8881a8fcdfcd8e950bfe363543c7344672
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fastp/package.nix b/pkgs/by-name/fa/fastp/package.nix
index 70e514d3afd8..052875580420 100644
--- a/pkgs/by-name/fa/fastp/package.nix
+++ b/pkgs/by-name/fa/fastp/package.nix
@@ -42,6 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     homepage = "https://github.com/OpenGene/fastp";
     maintainers = with lib.maintainers; [ jbedo ];
-    platforms = lib.platforms.x86_64;
+    platforms = lib.platforms.unix;
   };
 })
