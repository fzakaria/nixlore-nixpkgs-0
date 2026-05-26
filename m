From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redisinsight: update nodejs to 22 and pin electron
Date: Tue, 26 May 2026 13:45:17 +0000
Message-ID: <524452.patch.b0c92d2e062c@nixpkgs.nixlore.dev>
In-Reply-To: <524452@nixpkgs.nixlore.dev>
References: <524452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524452/commits/b0c92d2e062c5627e80f3b4bea63ef8fc8f84ea3
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redisinsight/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/redisinsight/package.nix b/pkgs/by-name/re/redisinsight/package.nix
index 68167e401eb8..e49e4ca61388 100644
--- a/pkgs/by-name/re/redisinsight/package.nix
+++ b/pkgs/by-name/re/redisinsight/package.nix
@@ -9,17 +9,18 @@
   copyDesktopItems,
   dart-sass,
   makeWrapper,
-  nodejs-slim_20,
+  nodejs-slim_22,
   pkg-config,
   yarnConfigHook,
 
-  electron,
+  electron_39,
   libsecret,
   sqlite,
 }:
 
 let
-  nodejs = nodejs-slim_20;
+  nodejs = nodejs-slim_22;
+  electron = electron_39;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "redisinsight";
