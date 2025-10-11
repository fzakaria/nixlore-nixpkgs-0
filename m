From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/90] nixos/artalk: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:20 +0000
Message-ID: <450933.patch.e2c2c4c66cdf@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/e2c2c4c66cdffef6ce12b64ac0ef1aeba2428aef
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/artalk.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/artalk.nix b/nixos/modules/services/web-apps/artalk.nix
index 34ae4d2e3a77..8a42b67981b0 100644
--- a/nixos/modules/services/web-apps/artalk.nix
+++ b/nixos/modules/services/web-apps/artalk.nix
@@ -19,7 +19,7 @@ in
     services.artalk = {
       enable = lib.mkEnableOption "artalk, a comment system";
       configFile = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/etc/artalk/config.yml";
         description = "Artalk config file path. If it is not exist, Artalk will generate one.";
       };
@@ -29,7 +29,7 @@ in
         description = "allow Artalk store the settings to config file persistently";
       };
       workdir = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/var/lib/artalk";
         description = "Artalk working directory";
       };
