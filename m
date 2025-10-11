From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 81/90] nixos/sitespeed-io: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:44 +0000
Message-ID: <450933.patch.677d3b112d8e@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/677d3b112d8e3e68d9f8046a49755f157e4da352
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/sitespeed-io.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/sitespeed-io.nix b/nixos/modules/services/networking/sitespeed-io.nix
index c00a10d40d71..6dcb6632f5a2 100644
--- a/nixos/modules/services/networking/sitespeed-io.nix
+++ b/nixos/modules/services/networking/sitespeed-io.nix
@@ -22,7 +22,7 @@ in
 
     dataDir = lib.mkOption {
       default = "/var/lib/sitespeed-io";
-      type = lib.types.str;
+      type = lib.types.path;
       description = "The base sitespeed-io data directory.";
     };
 
