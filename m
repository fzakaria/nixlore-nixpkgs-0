From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig_0_17: 0.17.0 -> 0.17.1
Date: Tue, 03 Nov 2026 05:38:37 +0000
Message-ID: <582554.patch.3307dce273eb@nixpkgs.nixlore.dev>
In-Reply-To: <582554@nixpkgs.nixlore.dev>
References: <582554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582554/commits/3307dce273ebe6c97eb7e783770583eb3603141b
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/ziglang/zig/compare/0.17.0...0.17.1
---
 pkgs/development/compilers/zig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
index dbde4cc37479..a2e3764cc857 100644
--- a/pkgs/development/compilers/zig/default.nix
+++ b/pkgs/development/compilers/zig/default.nix
@@ -26,9 +26,9 @@ let
       llvmPackages = llvmPackages_21;
       hash = "sha256-2sTMhaasyrKoBnyH/hQrNCbi0Vh6HekIrpE4XkyQulQ=";
     };
-    "0.17.0" = {
+    "0.17.1" = {
       llvmPackages = llvmPackages_22;
-      hash = "sha256-dXy3DrGQHDpXCnr+Wi/1tPEktPm9bBDJQiQ/0VyiMaM=";
+      hash = "sha256-oC6L2B6kpxqLMZTOA7iScA3UrYF+T7t09ryfPeSwY5M=";
     };
   }
   // zigVersions;
