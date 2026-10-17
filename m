From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] greenlight: switch to ruby_3_4
Date: Sat, 17 Oct 2026 22:28:04 +0000
Message-ID: <575425.patch.0d2a779f7620@nixpkgs.nixlore.dev>
In-Reply-To: <575425@nixpkgs.nixlore.dev>
References: <575425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575425/commits/0d2a779f7620b4db35bcf21185077aca97f41926
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greenlight/package.nix | 4 ++--
 pkgs/by-name/gr/greenlight/update.sh   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
index f7f9609a6e04..452c9ea96de3 100644
--- a/pkgs/by-name/gr/greenlight/package.nix
+++ b/pkgs/by-name/gr/greenlight/package.nix
@@ -6,7 +6,7 @@
   fetchNpmDeps,
   nodejs_26,
   npmHooks,
-  ruby_3_3,
+  ruby_3_4,
   makeWrapper,
   which,
   nixosTests,
@@ -15,7 +15,7 @@
 }:
 
 let
-  ruby = ruby_3_3;
+  ruby = ruby_3_4;
   nodejs = nodejs_26;
 in
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/gr/greenlight/update.sh b/pkgs/by-name/gr/greenlight/update.sh
index 163488e6ba33..306a591b14bc 100755
--- a/pkgs/by-name/gr/greenlight/update.sh
+++ b/pkgs/by-name/gr/greenlight/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bundix ruby_3_3 nixfmt
+#!nix-shell -i bash -p bundix ruby_3_4 nixfmt
 set -eu -o pipefail
 set -x
 dir="$(dirname "$(readlink -f "$0")")"
