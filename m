From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/90] nixos/aerospike: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:27 +0000
Message-ID: <450933.patch.fd979d5041ac@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/fd979d5041ac0489646541182b88916e3bf0d958
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/aerospike.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/aerospike.nix b/nixos/modules/services/databases/aerospike.nix
index 3e9bb5381148..632971c83cbe 100644
--- a/nixos/modules/services/databases/aerospike.nix
+++ b/nixos/modules/services/databases/aerospike.nix
@@ -46,7 +46,7 @@ in
       package = lib.mkPackageOption pkgs "aerospike" { };
 
       workDir = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/var/lib/aerospike";
         description = "Location where Aerospike stores its files";
       };
