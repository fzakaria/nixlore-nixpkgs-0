From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kexec-tools: mark powerpc-linux as bad platform
Date: Sat, 20 Sep 2025 19:47:42 +0000
Message-ID: <444753.patch.6c726de7268a@nixpkgs.nixlore.dev>
In-Reply-To: <444753@nixpkgs.nixlore.dev>
References: <444753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444753/commits/6c726de7268aabd6be3a69aab4a1543f53cb5506
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kexec-tools/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ke/kexec-tools/package.nix b/pkgs/by-name/ke/kexec-tools/package.nix
index 9c32fb24d70d..d4afe126caa4 100644
--- a/pkgs/by-name/ke/kexec-tools/package.nix
+++ b/pkgs/by-name/ke/kexec-tools/package.nix
@@ -80,6 +80,7 @@ stdenv.mkDerivation rec {
       "riscv32-linux"
       "sparc-linux"
       "sparc64-linux"
+      "powerpc-linux"
     ];
     license = licenses.gpl2Only;
     mainProgram = "kexec";
