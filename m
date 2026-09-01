From: "Your Name" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update lumen-browser package and remove shell.nix
Date: Tue, 01 Sep 2026 13:04:07 +0000
Message-ID: <558790.patch.15865445448a@nixpkgs.nixlore.dev>
In-Reply-To: <558790@nixpkgs.nixlore.dev>
References: <558790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558790/commits/15865445448a6edb24dd277c12285b26c437371e
X-GitHub-Login: 8E1P2E8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lumen-browser-feature.bundle              | Bin 0 -> 2878 bytes
 pkgs/by-name/lu/lumen-browser/package.nix |   4 ++++
 shell.nix                                 |   4 ----
 3 files changed, 4 insertions(+), 4 deletions(-)
 create mode 100644 lumen-browser-feature.bundle
 delete mode 100644 shell.nix

diff --git a/lumen-browser-feature.bundle b/lumen-browser-feature.bundle
new file mode 100644
index 0000000000000000000000000000000000000000..1c06780a7a1546e8559f69e021cdf60ad90d9692
GIT binary patch
literal 2878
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

literal 0
HcmV?d00001

diff --git a/pkgs/by-name/lu/lumen-browser/package.nix b/pkgs/by-name/lu/lumen-browser/package.nix
index afd92bf37bd5..3e9344169312 100644
--- a/pkgs/by-name/lu/lumen-browser/package.nix
+++ b/pkgs/by-name/lu/lumen-browser/package.nix
@@ -3,6 +3,8 @@
 , fetchFromGitHub
 , makeWrapper
 , electron
+, kubo
+, nodejs
 }:
 
 buildNpmPackage rec {
@@ -29,6 +31,8 @@ buildNpmPackage rec {
 
     mkdir -p $out/bin
     makeWrapper ${electron}/bin/electron $out/bin/lumen-browser \
+      --set ELECTRON_OVERRIDE_DIST_PATH "${electron}/bin" \
+      --prefix PATH : "${lib.makeBinPath [ kubo nodejs ]}" \
       --add-flags "$out/lib/node_modules/lumen-browser/electron/main.cjs" \
       --add-flags "\$@"
   '';
diff --git a/shell.nix b/shell.nix
deleted file mode 100644
index 63b0c8bed4b3..000000000000
--- a/shell.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-let pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz") {};
-in pkgs.mkShell {
-  buildInputs = [ pkgs.nodejs pkgs.kubo pkgs.electron ];
-}
