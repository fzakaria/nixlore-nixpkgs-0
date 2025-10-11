From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/90] nixos/tp-auto-kbbl: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:48 +0000
Message-ID: <450933.patch.a3848c46013e@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/a3848c46013ee770e51606cbf4bb0537c1bdd0e4
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/tp-auto-kbbl.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/tp-auto-kbbl.nix b/nixos/modules/services/misc/tp-auto-kbbl.nix
index 2af0521b848a..034719203f56 100644
--- a/nixos/modules/services/misc/tp-auto-kbbl.nix
+++ b/nixos/modules/services/misc/tp-auto-kbbl.nix
@@ -26,7 +26,7 @@ in
       };
 
       device = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/dev/input/event0";
         description = "Device watched for activities.";
       };
