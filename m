From: "mfukuba" <12195032+mfukuba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby_4_0: 4.0.4 -> 4.0.5
Date: Wed, 20 May 2026 01:33:11 +0000
Message-ID: <522117.patch.0c01f5234388@nixpkgs.nixlore.dev>
In-Reply-To: <522117@nixpkgs.nixlore.dev>
References: <522117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522117/commits/0c01f5234388af0723f7c5226447c43a28a1ae62
X-GitHub-Login: mfukuba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/ruby/ruby/releases/tag/v4.0.5
---
 pkgs/development/interpreters/ruby/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 797dbf854657..e6eae5b7f7d2 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -181,10 +181,6 @@ let
             // lib.optionalAttrs docSupport {
               # Have `configure' avoid `/usr/bin/nroff' in non-chroot builds.
               NROFF = "${groff}/bin/nroff";
-            }
-            // lib.optionalAttrs (docSupport && ver.majMin == "4.0") {
-              # RDoc parses referenced source files with the locale encoding.
-              LANG = "C.UTF-8";
             };
 
           enableParallelBuilding = true;
@@ -415,8 +411,8 @@ in
   };
 
   ruby_4_0 = generic {
-    version = rubyVersion "4" "0" "4" "";
-    hash = "sha256-819u36Pauz9yP50M8ZBsZRKud/TkEqseaMxukdIw+oA=";
+    version = rubyVersion "4" "0" "5" "";
+    hash = "sha256-fWFJB5pj+K4dMmyfplxgGbotwxVerns5FZgXkRyIlY4=";
     cargoHash = "sha256-z7NwWc4TaR042hNx0xgRkh/BQEpEJtE53cfrN0qNiE0=";
   };
 
