From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] robustirc-bridge: 1.9.0 -> 1.11.0
Date: Mon, 24 Aug 2026 20:30:11 +0000
Message-ID: <556194.patch.07785e847cfa@nixpkgs.nixlore.dev>
In-Reply-To: <556194@nixpkgs.nixlore.dev>
References: <556194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556194/commits/07785e847cfacb78a78c91cd4cadb537e8ccba77
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/robustirc-bridge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/robustirc-bridge/package.nix b/pkgs/by-name/ro/robustirc-bridge/package.nix
index 560b2f1edba1..7001f51af002 100644
--- a/pkgs/by-name/ro/robustirc-bridge/package.nix
+++ b/pkgs/by-name/ro/robustirc-bridge/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "robustirc-bridge";
-  version = "1.9.0";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "robustirc";
     repo = "bridge";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-8SNy3xqVahBuEXCrG21zIggXeahbzJtqtFMxfp+r48g=";
+    hash = "sha256-Y46DHmKqfrMCcGzZSzuEa3XllxCLt8SgKh/pBeK4izU=";
   };
 
   vendorHash = "sha256-NBouR+AwQd7IszEcnYRxHFKtCdVTdfOWnzYjdZ5fXfs=";
