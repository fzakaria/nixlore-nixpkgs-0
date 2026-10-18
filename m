From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kexec-tools: add riscv64-linux support
Date: Sun, 18 Oct 2026 13:40:39 +0000
Message-ID: <575611.patch.875f2bf8c36a@nixpkgs.nixlore.dev>
In-Reply-To: <575611@nixpkgs.nixlore.dev>
References: <575611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575611/commits/875f2bf8c36a55b1f7417ed9ba4a031f13e8515f
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kexec-tools/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ke/kexec-tools/package.nix b/pkgs/by-name/ke/kexec-tools/package.nix
index bfcde6c16868..ef86b4ae48c4 100644
--- a/pkgs/by-name/ke/kexec-tools/package.nix
+++ b/pkgs/by-name/ke/kexec-tools/package.nix
@@ -70,7 +70,6 @@ stdenv.mkDerivation rec {
     badPlatforms = [
       "microblaze-linux"
       "microblazeel-linux"
-      "riscv64-linux"
       "riscv32-linux"
       "sparc-linux"
       "sparc64-linux"
