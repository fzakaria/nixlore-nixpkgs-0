From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dix: add riscv64 support
Date: Thu, 08 Oct 2026 07:27:33 +0000
Message-ID: <571629.patch.08eb16bb2909@nixpkgs.nixlore.dev>
In-Reply-To: <571629@nixpkgs.nixlore.dev>
References: <571629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571629/commits/08eb16bb2909fe4ae4e70b52b4c1f71b9bc0ef41
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/di/dix/package.nix b/pkgs/by-name/di/dix/package.nix
index 4679ba104917..3f3915c71f9c 100644
--- a/pkgs/by-name/di/dix/package.nix
+++ b/pkgs/by-name/di/dix/package.nix
@@ -34,6 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "x86_64-linux"
       "aarch64-linux"
       "aarch64-darwin"
+      "riscv64-linux"
     ];
     maintainers = with lib.maintainers; [
       faukah
