From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/90] nixos/pgmanage: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:34 +0000
Message-ID: <450933.patch.d6ba648b1225@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/d6ba648b1225b6a2ea1f85ffa24751009dc83676
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/pgmanage.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/pgmanage.nix b/nixos/modules/services/databases/pgmanage.nix
index f638aefb4b52..33afbbd01842 100644
--- a/nixos/modules/services/databases/pgmanage.nix
+++ b/nixos/modules/services/databases/pgmanage.nix
@@ -130,7 +130,7 @@ in
     };
 
     sqlRoot = lib.mkOption {
-      type = lib.types.str;
+      type = lib.types.path;
       default = "/var/lib/pgmanage";
       description = ''
         This tells pgmanage where to put the SQL file history. All tabs are saved
