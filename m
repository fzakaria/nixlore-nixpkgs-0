From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] criu: add riscv64 support
Date: Fri, 24 Jul 2026 18:50:52 +0000
Message-ID: <545342.patch.89951a73a230@nixpkgs.nixlore.dev>
In-Reply-To: <545342@nixpkgs.nixlore.dev>
References: <545342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545342/commits/89951a73a2306b9a960fc94dbcd963be785ffa6e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/criu/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cr/criu/package.nix b/pkgs/by-name/cr/criu/package.nix
index ddf9248caa43..f96504b19735 100644
--- a/pkgs/by-name/cr/criu/package.nix
+++ b/pkgs/by-name/cr/criu/package.nix
@@ -107,6 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
         "s390" = "s390";
         "mips" = "mips";
         "loongarch" = "loongarch64";
+        "riscv" = "riscv64";
       };
     in
     [
@@ -159,6 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-linux"
       "armv7l-linux"
       "loongarch64-linux"
+      "riscv64-linux"
     ];
     maintainers = [ lib.maintainers.thoughtpolice ];
   };
