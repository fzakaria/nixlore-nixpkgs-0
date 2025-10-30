From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] nixos/mpd: small indentation fix
Date: Thu, 30 Oct 2025 13:12:54 +0000
Message-ID: <456989.patch.5759fff21b3e@nixpkgs.nixlore.dev>
In-Reply-To: <456989@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989/commits/5759fff21b3eb19d9cbd74cce205c5629e2cace6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/mpd.nix | 36 ++++++++++++++--------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
index 6897c9bfb34c..0e58ca1e100f 100644
--- a/nixos/modules/services/audio/mpd.nix
+++ b/nixos/modules/services/audio/mpd.nix
@@ -138,24 +138,24 @@ in
         '';
       };
 
-        bind_to_address = lib.mkOption {
-          type = lib.types.str;
-          default = "127.0.0.1";
-          example = "any";
-          description = ''
-            The address for the daemon to listen on.
-            Use `any` to listen on all addresses.
-          '';
-        };
-
-        port = lib.mkOption {
-          type = lib.types.port;
-          default = 6600;
-          description = ''
-            This setting is the TCP port that is desired for the daemon to get assigned
-            to.
-          '';
-        };
+      bind_to_address = lib.mkOption {
+        type = lib.types.str;
+        default = "127.0.0.1";
+        example = "any";
+        description = ''
+          The address for the daemon to listen on.
+          Use `any` to listen on all addresses.
+        '';
+      };
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 6600;
+        description = ''
+          This setting is the TCP port that is desired for the daemon to get assigned
+          to.
+        '';
+      };
 
       db_file = lib.mkOption {
         type = lib.types.nullOr lib.types.str;
