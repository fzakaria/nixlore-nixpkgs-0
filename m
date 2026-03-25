From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] maintainers: add Ai-Ya-Ya
Date: Wed, 25 Mar 2026 21:16:06 +0000
Message-ID: <503508.patch.1e5d74e3ff5a@nixpkgs.nixlore.dev>
In-Reply-To: <503508@nixpkgs.nixlore.dev>
References: <503508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503508/commits/1e5d74e3ff5ab76652ae3dfcf2a1bd88ed91ee23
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
index 72b45f03d786..7539bca0a7b8 100644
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
index 7aa716d6ce31..874214a8c912 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -127,6 +127,8 @@ extra-packages:
 
 # keep-sorted start skip_lines=1 case=no
 package-maintainers:
+  Ai-Ya-Ya:
+    - duckdb-ffi
   alexfmpe:
     - basic-sop
     - commutative-semigroups
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index ae8359947fa2..62f38fc8f18d 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -208574,6 +208574,7 @@ self: {
       ];
       description = "Haskell FFI bindings for DuckDB";
       license = lib.licensesSpdx."MPL-2.0";
+      maintainers = [ lib.maintainers.Ai-Ya-Ya ];
     }
   ) { inherit (pkgs) duckdb; };
 
