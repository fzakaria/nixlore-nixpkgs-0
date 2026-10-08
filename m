From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syzkaller: add riscv64 support
Date: Thu, 08 Oct 2026 07:09:08 +0000
Message-ID: <571627.patch.e2df38c060c6@nixpkgs.nixlore.dev>
In-Reply-To: <571627@nixpkgs.nixlore.dev>
References: <571627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571627/commits/e2df38c060c6c090a886c830c7f305a5a98cbbbb
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syzkaller/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sy/syzkaller/package.nix b/pkgs/by-name/sy/syzkaller/package.nix
index 278d68fd7b04..31c0bf53d34d 100644
--- a/pkgs/by-name/sy/syzkaller/package.nix
+++ b/pkgs/by-name/sy/syzkaller/package.nix
@@ -10,6 +10,7 @@ let
     "x86_64" = "amd64";
     "i686" = "386";
     "aarch64" = "arm64";
+    "riscv64" = "riscv64";
   };
   targetSystem = lib.systems.parse.mkSystemFromString stdenv.targetPlatform.system;
   targetOS = targetSystem.kernel.name;
