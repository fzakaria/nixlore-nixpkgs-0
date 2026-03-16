From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] lib.contracts: format
Date: Mon, 16 Mar 2026 03:53:13 +0000
Message-ID: <500287.patch.cf1ebad3cad8@nixpkgs.nixlore.dev>
In-Reply-To: <500287@nixpkgs.nixlore.dev>
References: <500287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500287/commits/cf1ebad3cad8a8f5021783061fe34a78486c1feb
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>
---
 lib/contracts/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/lib/contracts/default.nix b/lib/contracts/default.nix
index 5854a098f50e..a8ce0a4d5409 100644
--- a/lib/contracts/default.nix
+++ b/lib/contracts/default.nix
@@ -1,7 +1,13 @@
 { lib, ... }:
 let
   inherit (lib) mkOption modules types;
-  inherit (types) attrsOf listOf option submodule str;
+  inherit (types)
+    attrsOf
+    listOf
+    option
+    submodule
+    str
+    ;
   contractModule = mkOption {
     type = submodule {
       options = {
