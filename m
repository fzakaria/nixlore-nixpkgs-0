From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/90] nixos/kanboard: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:14 +0000
Message-ID: <450933.patch.d9f5d1e4513e@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/d9f5d1e4513e4e5f31cac58fca102575d4161cce
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/kanboard.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/kanboard.nix b/nixos/modules/services/web-apps/kanboard.nix
index 6c12cb6e2bb7..bc46cb942b21 100644
--- a/nixos/modules/services/web-apps/kanboard.nix
+++ b/nixos/modules/services/web-apps/kanboard.nix
@@ -19,7 +19,7 @@ in
     package = lib.mkPackageOption pkgs "kanboard" { };
 
     dataDir = lib.mkOption {
-      type = lib.types.str;
+      type = lib.types.path;
       default = "/var/lib/kanboard";
       description = "Default data folder for Kanboard.";
       example = "/mnt/kanboard";
