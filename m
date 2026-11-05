From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envfs: 1.2.0 -> 1.3.0
Date: Thu, 05 Nov 2026 15:08:46 +0000
Message-ID: <583653.patch.abd55fd82334@nixpkgs.nixlore.dev>
In-Reply-To: <583653@nixpkgs.nixlore.dev>
References: <583653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583653/commits/abd55fd82334744adac31eb0e679716deef7823c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envfs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envfs/package.nix b/pkgs/by-name/en/envfs/package.nix
index 292debf2dcde..0019e27de6da 100644
--- a/pkgs/by-name/en/envfs/package.nix
+++ b/pkgs/by-name/en/envfs/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "envfs";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "envfs";
     rev = finalAttrs.version;
-    hash = "sha256-hj/6zS9ebF0IDqgc1Dne59nWx80nk6jn2gj8BzQUFIQ=";
+    hash = "sha256-+RDJKyzF3jx/D5L45RybzivMjHOYe1Y4rIw9Y1G2z+g=";
   };
 
-  cargoHash = "sha256-dz3gpE464jnmSDsAsmJHcxUsEKeUURNoUjgGU2214Xg=";
+  cargoHash = "sha256-v3v0nGaBNCvDMVt6b5RqlgbW6uWiXHHwTGApX61abog=";
 
   postInstall = ''
     ln -s envfs $out/bin/mount.envfs
