From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/90] nixos/ocis: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:42 +0000
Message-ID: <450933.patch.67192b8254b6@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/67192b8254b691c31e2abeb5c6bf6d3358d40e69
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/ocis.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
index daf4d5647a2a..f4271066e2a1 100644
--- a/nixos/modules/services/web-apps/ocis.nix
+++ b/nixos/modules/services/web-apps/ocis.nix
@@ -92,7 +92,7 @@ in
 
       stateDir = lib.mkOption {
         default = "/var/lib/ocis";
-        type = types.str;
+        type = types.path;
         description = "ownCloud data directory.";
       };
 
