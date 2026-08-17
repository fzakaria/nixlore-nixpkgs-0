From: "Asa Paparo" <asapaparo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spirv-llvm-translator: remove unused argument
Date: Mon, 17 Aug 2026 22:59:15 +0000
Message-ID: <553742.patch.37d7fb996fb3@nixpkgs.nixlore.dev>
In-Reply-To: <553742@nixpkgs.nixlore.dev>
References: <553742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553742/commits/37d7fb996fb3101f7f16b04109091bafc9779c60
X-GitHub-Login: anglesideangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirv-llvm-translator/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
index b86f3424f750..4fa49a4db564 100644
--- a/pkgs/by-name/sp/spirv-llvm-translator/package.nix
+++ b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   srcOnly,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   lit,
