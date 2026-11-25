From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich-public-proxy: 4.1.2 -> 4.2.0
Date: Wed, 25 Nov 2026 20:29:47 +0000
Message-ID: <593266.patch.4c8674ef8540@nixpkgs.nixlore.dev>
In-Reply-To: <593266@nixpkgs.nixlore.dev>
References: <593266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593266/commits/4c8674ef854039e4d6cdc80fbe11db2b1b0f7914
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich-public-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/immich-public-proxy/package.nix b/pkgs/by-name/im/immich-public-proxy/package.nix
index b62d87e61b83..f2fc898d783e 100644
--- a/pkgs/by-name/im/immich-public-proxy/package.nix
+++ b/pkgs/by-name/im/immich-public-proxy/package.nix
@@ -9,15 +9,15 @@
 }:
 buildNpmPackage rec {
   pname = "immich-public-proxy";
-  version = "4.1.2";
+  version = "4.2.0";
   src = fetchFromGitHub {
     owner = "alangrainger";
     repo = "immich-public-proxy";
     tag = "v${version}";
-    hash = "sha256-MJ5VoBHXM5Mxch4nVaFk0B8/SNjkXf8oXQgnRwscc4E=";
+    hash = "sha256-T146Sco4D82bWOM+xt+HRMUbjZVWpMWWupHzoj+tLiQ=";
   };
 
-  npmDepsHash = "sha256-oKS034t7X0kJhVSRSUNyJRo3NDjjqP/LUm7rHl+6oSo=";
+  npmDepsHash = "sha256-P9md3D8Lyya1U+YR8OulguzxGt5+wr9fIpNKnZTeXQA=";
 
   nativeBuildInputs = [ makeWrapper ];
 
