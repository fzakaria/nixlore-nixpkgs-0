From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: drop riscv64 support
Date: Sun, 11 Oct 2026 04:32:36 +0000
Message-ID: <572686.patch.d3df871f6871@nixpkgs.nixlore.dev>
In-Reply-To: <572686@nixpkgs.nixlore.dev>
References: <572686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572686/commits/d3df871f6871e2bfd081dbf211059cc88ade8cee
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybird/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 31f9c28fb95e..843b6ad9fed5 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -312,7 +312,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
-      "riscv64-linux"
       "aarch64-darwin"
     ];
     mainProgram = "Ladybird";
