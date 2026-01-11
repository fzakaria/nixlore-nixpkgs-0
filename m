From: =?utf-8?q?Ren=C3=A9_Neumann?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dokuwiki: Slight improvement of documentation
Date: Sun, 11 Jan 2026 21:36:06 +0000
Message-ID: <479155.patch.e21ed8ddccbd@nixpkgs.nixlore.dev>
In-Reply-To: <479155@nixpkgs.nixlore.dev>
References: <479155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479155/commits/e21ed8ddccbd7ab23cba194a6a5b3e4579fa52cf
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/dokuwiki.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
index d1c0d2103522..7b14930cd90d 100644
--- a/nixos/modules/services/web-apps/dokuwiki.nix
+++ b/nixos/modules/services/web-apps/dokuwiki.nix
@@ -252,7 +252,7 @@ let
             else
               null;
           description = ''
-            Location of the dokuwiki acl rules. Mutually exclusive with services.dokuwiki.acl
+            Location of the dokuwiki acl rules.
             Mutually exclusive with services.dokuwiki.acl which is preferred.
             Consult documentation <https://www.dokuwiki.org/acl> for further instructions.
             Example: <https://github.com/splitbrain/dokuwiki/blob/master/conf/acl.auth.php.dist>
@@ -294,7 +294,7 @@ let
           type = types.listOf types.path;
           default = [ ];
           description = ''
-            List of path(s) to respective plugin(s) which are copied from the 'plugin' directory.
+            List of path(s) to respective plugin(s) which are copied into the 'plugin' directory.
 
             ::: {.note}
             These plugins need to be packaged before use, see example.
@@ -312,7 +312,7 @@ let
                 };
                 installPhase = "mkdir -p $out; cp -R * $out/";
               };
-            # And then pass this theme to the plugin list like this:
+            # And then pass this plugin to the plugin list like this:
             in [ plugin-icalevents ]
           '';
         };
@@ -321,7 +321,7 @@ let
           type = types.listOf types.path;
           default = [ ];
           description = ''
-            List of path(s) to respective template(s) which are copied from the 'tpl' directory.
+            List of path(s) to respective template(s) which are copied into the 'tpl' directory.
 
             ::: {.note}
             These templates need to be packaged before use, see example.
