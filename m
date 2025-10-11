From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/90] nixos/rstudio-server: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:28 +0000
Message-ID: <450933.patch.35b4d8acd056@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/35b4d8acd05693ef871b624ee5cc0f3d5ea0f0bd
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/rstudio-server/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/development/rstudio-server/default.nix b/nixos/modules/services/development/rstudio-server/default.nix
index d83029388c3d..022bde5b6d1a 100644
--- a/nixos/modules/services/development/rstudio-server/default.nix
+++ b/nixos/modules/services/development/rstudio-server/default.nix
@@ -29,7 +29,7 @@ in
     enable = lib.mkEnableOption "RStudio server";
 
     serverWorkingDir = lib.mkOption {
-      type = lib.types.str;
+      type = lib.types.path;
       default = "/var/lib/rstudio-server";
       description = ''
         Default working directory for server (server-working-dir in rserver.conf).
