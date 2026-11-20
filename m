From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig: drop remaining reference to llvmPackages_18
Date: Fri, 20 Nov 2026 14:29:05 +0000
Message-ID: <590880.patch.dc31440def1a@nixpkgs.nixlore.dev>
In-Reply-To: <590880@nixpkgs.nixlore.dev>
References: <590880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590880/commits/dc31440def1a04ae4f27df2bac262a664762ee96
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
index 7c92eb9b8a72..91f4586476d2 100644
--- a/pkgs/development/compilers/zig/default.nix
+++ b/pkgs/development/compilers/zig/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   callPackage,
-  llvmPackages_18,
   llvmPackages_19,
   llvmPackages_20,
   llvmPackages_21,
