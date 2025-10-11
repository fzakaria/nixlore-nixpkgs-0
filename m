From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/90] nixos/bird-lg: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:59 +0000
Message-ID: <450933.patch.8fdea6ca1e32@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/8fdea6ca1e320f5afd73467237af4c7e3de7c794
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bird-lg.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/bird-lg.nix b/nixos/modules/services/networking/bird-lg.nix
index 8b7977c2ae4d..9e0afec35047 100644
--- a/nixos/modules/services/networking/bird-lg.nix
+++ b/nixos/modules/services/networking/bird-lg.nix
@@ -231,7 +231,7 @@ in
         };
 
         birdSocket = lib.mkOption {
-          type = lib.types.str;
+          type = lib.types.path;
           default = "/var/run/bird/bird.ctl";
           description = "Bird control socket path.";
         };
