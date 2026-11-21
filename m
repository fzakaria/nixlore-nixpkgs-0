From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] haskell.packages.microhs.containers: 0.8 -> 0.8.1
Date: Sat, 21 Nov 2026 12:31:36 +0000
Message-ID: <591265.patch.11dc4af5942d@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/11dc4af5942d5ca1374eb05d42222b1213d12c09
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-microhs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-microhs.nix b/pkgs/development/haskell-modules/configuration-microhs.nix
index 91d916c8c331..6ca827187b14 100644
--- a/pkgs/development/haskell-modules/configuration-microhs.nix
+++ b/pkgs/development/haskell-modules/configuration-microhs.nix
@@ -36,7 +36,7 @@ self: super: {
   binary = markBroken self.binary_0_8_9_3;
   Cabal = doDistribute self.Cabal_3_16_1_0;
   Cabal-syntax = doDistribute self.Cabal-syntax_3_16_1_0;
-  containers = doDistribute self.containers_0_8;
+  containers = doDistribute self.containers_0_8_1;
   exceptions = doDistribute self.exceptions_0_10_12;
   file-io = markBroken self.file-io_0_2_0;
   filepath = doDistribute self.filepath_1_5_5_0;
