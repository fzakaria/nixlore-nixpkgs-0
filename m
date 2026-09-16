From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snmalloc: remove unused stdenv
Date: Wed, 16 Sep 2026 11:36:27 +0000
Message-ID: <563856.patch.0fd3a96a8495@nixpkgs.nixlore.dev>
In-Reply-To: <563856@nixpkgs.nixlore.dev>
References: <563856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563856/commits/0fd3a96a84950ed8f2cbddce891d699891a86cb0
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snmalloc/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sn/snmalloc/package.nix b/pkgs/by-name/sn/snmalloc/package.nix
index 1fc41faf3585..6ad92a03e2c1 100644
--- a/pkgs/by-name/sn/snmalloc/package.nix
+++ b/pkgs/by-name/sn/snmalloc/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   clangStdenv,
   fetchFromGitHub,
   cmake,
