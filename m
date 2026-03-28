From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/veilid: node_id -> public_keys
Date: Sat, 28 Mar 2026 00:38:14 +0000
Message-ID: <504262.patch.816867652acf@nixpkgs.nixlore.dev>
In-Reply-To: <504262@nixpkgs.nixlore.dev>
References: <504262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504262/commits/816867652acf6ffb8d7c33e43f42e54175d09c0a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1af3286800af08025dfe8c220c0c53fde2b48818)
---
 nixos/modules/services/networking/veilid.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/veilid.nix b/nixos/modules/services/networking/veilid.nix
index d471a5f61952..3540e9abd849 100644
--- a/nixos/modules/services/networking/veilid.nix
+++ b/nixos/modules/services/networking/veilid.nix
@@ -193,7 +193,7 @@ in
                   default = [ "bootstrap.veilid.net" ];
                   description = "Host name of existing well-known Veilid bootstrap servers for the network to connect to.";
                 };
-                node_id = lib.mkOption {
+                public_keys = lib.mkOption {
                   type = lib.types.nullOr lib.types.str;
                   default = null;
                   description = "Base64-encoded public key for the node, used as the node's ID.";
