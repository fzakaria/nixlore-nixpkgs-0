From: "en" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/etc: Refine descriptions
Date: Tue, 22 Sep 2026 15:51:55 +0000
Message-ID: <565901.patch.70d9bba79b23@nixpkgs.nixlore.dev>
In-Reply-To: <565901@nixpkgs.nixlore.dev>
References: <565901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565901/commits/70d9bba79b2342e964157f665944932923ec2671
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated descriptions for clarity and consistency.
---
 nixos/modules/system/etc/etc.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index 46cf116eabbb..cfed543714ea 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -150,8 +150,8 @@ in
                   type = lib.types.bool;
                   default = true;
                   description = ''
-                    Whether this /etc file should be generated.  This
-                    option allows specific /etc files to be disabled.
+                    Whether this `/etc` file should be generated.  This
+                    option allows specific `/etc` files to be disabled.
                   '';
                 };
 
@@ -167,7 +167,7 @@ in
                 text = lib.mkOption {
                   default = null;
                   type = lib.types.nullOr lib.types.lines;
-                  description = "Text of the file.";
+                  description = "Text content of the file.";
                 };
 
                 source = lib.mkOption {
@@ -180,7 +180,7 @@ in
                   default = "symlink";
                   example = "0600";
                   description = ''
-                    If set to something else than `symlink`,
+                    If set to something other than `symlink`,
                     the file is copied instead of symlinked, with the given
                     file mode.
                   '';
@@ -200,7 +200,7 @@ in
                   type = lib.types.int;
                   description = ''
                     GID of created file. Only takes effect when the file is
-                    copied (that is, the mode is not 'symlink').
+                    copied (that is, the mode is not `symlink`).
                   '';
                 };
 
@@ -208,9 +208,7 @@ in
                   default = "+${toString config.uid}";
                   type = lib.types.str;
                   description = ''
-                    User name of file owner.
-
-                    Only takes effect when the file is copied (that is, the
+                    User name of file owner. Only takes effect when the file is copied (that is, the
                     mode is not `symlink`).
 
                     When `services.userborn.enable`, this option has no effect.
