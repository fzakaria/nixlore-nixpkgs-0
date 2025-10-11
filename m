From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/90] nixos/kasmweb: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:01 +0000
Message-ID: <450933.patch.b302c8bda3c4@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/b302c8bda3c4bdba186535d8150e6cf6b9917a7e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/kasmweb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/kasmweb/default.nix b/nixos/modules/services/web-apps/kasmweb/default.nix
index a32116562686..284814cebfb9 100644
--- a/nixos/modules/services/web-apps/kasmweb/default.nix
+++ b/nixos/modules/services/web-apps/kasmweb/default.nix
@@ -86,7 +86,7 @@ in
     };
 
     datastorePath = lib.mkOption {
-      type = lib.types.str;
+      type = lib.types.path;
       default = "/var/lib/kasmweb";
       description = ''
         The directory used to store all data for kasmweb.
