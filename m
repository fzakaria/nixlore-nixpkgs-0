From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/udisks2: add h7x4 as maintainer
Date: Sun, 09 Aug 2026 13:00:55 +0000
Message-ID: <550777.patch.e3835786f601@nixpkgs.nixlore.dev>
In-Reply-To: <550777@nixpkgs.nixlore.dev>
References: <550777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550777/commits/e3835786f601fff0aeb974e4727d6c7bd0a6b660
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/udisks2.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/udisks2.nix b/nixos/tests/udisks2.nix
index 905eb927b8c3..04bf419c0f87 100644
--- a/nixos/tests/udisks2.nix
+++ b/nixos/tests/udisks2.nix
@@ -1,4 +1,4 @@
-{ pkgs, ... }:
+{ pkgs, lib, ... }:
 
 let
 
@@ -12,9 +12,7 @@ in
 
 {
   name = "udisks2";
-  meta = {
-    maintainers = [ ];
-  };
+  meta.maintainers = [ lib.maintainers.h7x4 ];
 
   nodes = {
     machine = {
