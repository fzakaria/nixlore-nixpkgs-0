From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svg-text-to-path: 2.0.5 -> 2.1.0
Date: Wed, 19 Nov 2025 22:08:54 +0000
Message-ID: <463306.patch.b0b12151909f@nixpkgs.nixlore.dev>
In-Reply-To: <463306@nixpkgs.nixlore.dev>
References: <463306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463306/commits/b0b12151909fac9e8083b766cf4caf32b27f2b26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svg-text-to-path/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svg-text-to-path/package.nix b/pkgs/by-name/sv/svg-text-to-path/package.nix
index bbccd111fc23..1eab9919b525 100644
--- a/pkgs/by-name/sv/svg-text-to-path/package.nix
+++ b/pkgs/by-name/sv/svg-text-to-path/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "svg-text-to-path";
-  version = "2.0.5";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "paulzi";
     repo = "svg-text-to-path";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ArAv/8JLQKdM3Lqdyx8XETPq3b6QcDwpwonpgoGlp9E=";
+    hash = "sha256-B6/8BbJ75jeFpTFIzL6BtMNCRL9181KxrUkaP9u9odA=";
   };
 
-  npmDepsHash = "sha256-hY8YrhvMlvcnLCVolhnnZHHq81fsOHyDgHlhyWeTEL0=";
+  npmDepsHash = "sha256-x593WtqC9Y8AweL6LOr228p1eAc1rI4C+6Ev1K3pUJo=";
   npmPackFlags = [ "--ignore-scripts" ];
   dontNpmBuild = true;
 
