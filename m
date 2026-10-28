From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] dotnet: add riscv64-linux to rid map
Date: Wed, 28 Oct 2026 16:14:03 +0000
Message-ID: <580113.patch.6ef3c71019d5@nixpkgs.nixlore.dev>
In-Reply-To: <580113@nixpkgs.nixlore.dev>
References: <580113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580113/commits/6ef3c71019d59f40b66163e0883024d531203b01
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5a3353b59a2dc253b0d2d15bb4468ecddbf906c9)
---
 pkgs/development/compilers/dotnet/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index 3eadb90bfa24..6657e0d96e73 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -39,6 +39,7 @@ makeScopeWithSplicing' {
       runtimeIdentifierMap = {
         "x86_64-linux" = "linux-x64";
         "aarch64-linux" = "linux-arm64";
+        "riscv64-linux" = "linux-riscv64";
         "x86_64-darwin" = "osx-x64";
         "aarch64-darwin" = "osx-arm64";
         "x86_64-windows" = "win-x64";
