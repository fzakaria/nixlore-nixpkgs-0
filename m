From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blowfish-tools: 3.2.0 -> 3.12.0
Date: Sun, 06 Dec 2026 00:49:55 +0000
Message-ID: <598148.patch.171746c4bbb8@nixpkgs.nixlore.dev>
In-Reply-To: <598148@nixpkgs.nixlore.dev>
References: <598148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598148/commits/171746c4bbb8a66d2366ff00d06f1afde650b5d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blowfish-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blowfish-tools/package.nix b/pkgs/by-name/bl/blowfish-tools/package.nix
index 5a6cea3a985f..33b50290c0d5 100644
--- a/pkgs/by-name/bl/blowfish-tools/package.nix
+++ b/pkgs/by-name/bl/blowfish-tools/package.nix
@@ -7,18 +7,18 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "blowfish-tools";
-  version = "3.2.0";
+  version = "3.12.0";
 
   src = fetchFromGitHub {
     owner = "nunocoracao";
     repo = "blowfish-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bVH+7YhClIpbSgtILgT/qL3ZmQYGRzA1drrb0cAkZmQ=";
+    hash = "sha256-X5efEDgd1pcsak3WP6ivdE+TbGMsDYLTMUZSJP8kgEQ=";
   };
 
   dontNpmBuild = true;
 
-  npmDepsHash = "sha256-KFR97H3uTskKkk7rXdn96/R59FJ2aeNeMo/OW8J4JXw=";
+  npmDepsHash = "sha256-7n5/egOLV5hSNkNjvSnPsENYywXZIzKNSHoCvNevB+k=";
 
   postFixup = ''
     wrapProgram $out/bin/blowfish-tools \
