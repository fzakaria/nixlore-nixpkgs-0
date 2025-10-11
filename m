From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/90] nixos/tautulli: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:43 +0000
Message-ID: <450933.patch.4676f849e007@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/4676f849e007fb93218a90c8889e96e096225e55
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/tautulli.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/tautulli.nix b/nixos/modules/services/misc/tautulli.nix
index dc3559ea94e0..66c128a98036 100644
--- a/nixos/modules/services/misc/tautulli.nix
+++ b/nixos/modules/services/misc/tautulli.nix
@@ -17,13 +17,13 @@ in
       enable = lib.mkEnableOption "Tautulli Plex Monitor";
 
       dataDir = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/var/lib/plexpy";
         description = "The directory where Tautulli stores its data files.";
       };
 
       configFile = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/var/lib/plexpy/config.ini";
         description = "The location of Tautulli's config file.";
       };
