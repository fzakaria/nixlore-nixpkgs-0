From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmaware: 2.8.0 -> 2.8.1
Date: Mon, 10 Aug 2026 17:28:18 +0000
Message-ID: <551203.patch.dbf024b8ca19@nixpkgs.nixlore.dev>
In-Reply-To: <551203@nixpkgs.nixlore.dev>
References: <551203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551203/commits/dbf024b8ca193c53e5f7bcdd4feafaf20afc0864
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmaware/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vm/vmaware/package.nix b/pkgs/by-name/vm/vmaware/package.nix
index a3158d8efd0b..54054b6d7802 100644
--- a/pkgs/by-name/vm/vmaware/package.nix
+++ b/pkgs/by-name/vm/vmaware/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vmaware";
-  version = "2.8.0";
+  version = "2.8.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "NotRequiem";
     repo = "VMAware";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KPjIk5nm27RcxGg3owfLVt+b1sL0y90IPPgeGv7fTgQ=";
+    hash = "sha256-hSnN3GIowHbL+SEgsnx1jr7busZ9BPw38ODhSw9lw6I=";
   };
 
   nativeBuildInputs = [ cmake ];
