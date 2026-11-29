From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envfs: 1.3.0 -> 1.3.1
Date: Sun, 29 Nov 2026 05:36:00 +0000
Message-ID: <594895.patch.c5826c313255@nixpkgs.nixlore.dev>
In-Reply-To: <594895@nixpkgs.nixlore.dev>
References: <594895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594895/commits/c5826c31325543757714ea529e1b552fb00c7581
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envfs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envfs/package.nix b/pkgs/by-name/en/envfs/package.nix
index 0019e27de6da..8a8e53f3821a 100644
--- a/pkgs/by-name/en/envfs/package.nix
+++ b/pkgs/by-name/en/envfs/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "envfs";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "envfs";
     rev = finalAttrs.version;
-    hash = "sha256-+RDJKyzF3jx/D5L45RybzivMjHOYe1Y4rIw9Y1G2z+g=";
+    hash = "sha256-fkjNjsCOLrs7/0l+01LdQObVq2TCQU+g3+Bm1cIOmVI=";
   };
 
-  cargoHash = "sha256-v3v0nGaBNCvDMVt6b5RqlgbW6uWiXHHwTGApX61abog=";
+  cargoHash = "sha256-JdEff1ZF/y2zkeXseuoSqsj3fY42cUZmVlTYW7niPNQ=";
 
   postInstall = ''
     ln -s envfs $out/bin/mount.envfs
