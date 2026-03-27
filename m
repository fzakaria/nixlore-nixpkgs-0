From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] maintainers: add Ai-Ya-Ya
Date: Fri, 27 Mar 2026 15:39:55 +0000
Message-ID: <504135.patch.6dd51223c7db@nixpkgs.nixlore.dev>
In-Reply-To: <504135@nixpkgs.nixlore.dev>
References: <504135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504135/commits/6dd51223c7db9ffa14d2b861ded741e69ff7f142
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                            | 7 +++++++
 .../haskell-modules/configuration-hackage2nix/main.yaml    | 2 ++
 pkgs/development/haskell-modules/hackage-packages.nix      | 1 +
 3 files changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 08392e400e6e..563d88a5a0d5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -843,6 +843,13 @@
     githubId = 209175;
     name = "Alesya Huzik";
   };
+  Ai-Ya-Ya = {
+    email = "spg2500@gmail.com";
+    github = "Ai-Ya-Ya";
+    githubId = 72513839;
+    matrix = "@aiya:catgirl.cloud";
+    name = "aiya";
+  };
   aij = {
     email = "aij+git@mrph.org";
     github = "aij";
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 1d1d63abd4b6..7817dc4b7cfd 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -117,6 +117,8 @@ extra-packages:
 
 # keep-sorted start skip_lines=1 case=no
 package-maintainers:
+  Ai-Ya-Ya:
+    - duckdb-ffi
   alexfmpe:
     - basic-sop
     - commutative-semigroups
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index c7d13a6bea23..2f1b147b6c26 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -207510,6 +207510,7 @@ self: {
       ];
       description = "Haskell FFI bindings for DuckDB";
       license = lib.licensesSpdx."MPL-2.0";
+      maintainers = [ lib.maintainers.Ai-Ya-Ya ];
     }
   ) { inherit (pkgs) duckdb; };
 
