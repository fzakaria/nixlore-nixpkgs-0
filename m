From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.janeStreet.janestreet_csv: drop
Date: Sat, 07 Nov 2026 18:41:11 +0000
Message-ID: <584635.patch.7d257c828167@nixpkgs.nixlore.dev>
In-Reply-To: <584635@nixpkgs.nixlore.dev>
References: <584635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584635/commits/7d257c82816718c085c139bfe3ed61f929ce9798
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/0.16.nix         | 21 -------------------
 .../ocaml-modules/janestreet/0.17.nix         | 21 -------------------
 2 files changed, 42 deletions(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.16.nix b/pkgs/development/ocaml-modules/janestreet/0.16.nix
index 15d4e6b8d927..2208d6fb5f70 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.16.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.16.nix
@@ -703,27 +703,6 @@ with self;
     ];
   };
 
-  janestreet_csv = janePackage {
-    pname = "janestreet_csv";
-    hash = "sha256-XLyHxVlgBvMIBrG2wzOudbKqy+N12Boheb3K+6o9y1o=";
-    propagatedBuildInputs = [
-      async
-      bignum
-      core_kernel
-      core_unix
-      csvfields
-      delimited_parsing
-      fieldslib
-      numeric_string
-      ppx_jane
-      re2
-      textutils
-      tyxml
-      ocaml_pcre
-    ];
-    meta.description = "Tools for working with CSVs on the command line";
-  };
-
   jane_rope = janePackage {
     pname = "jane_rope";
     hash = "sha256-MpjbwV+VS3qRuW8kxhjGzsITEdrPeWyr0V+LiKR6U8U=";
diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
index 22677ff2d6bf..b5a5e9b60231 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.17.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.17.nix
@@ -790,27 +790,6 @@ with self;
     ];
   };
 
-  janestreet_csv = janePackage {
-    pname = "janestreet_csv";
-    hash = "sha256-at7ywGDaYIDsqhxxLYJhB8a697ccfPtKKI8LvCmRgG8=";
-    propagatedBuildInputs = [
-      async
-      bignum
-      core_kernel
-      core_unix
-      csvfields
-      delimited_parsing
-      fieldslib
-      numeric_string
-      ppx_jane
-      re2
-      textutils
-      tyxml
-      ocaml_pcre
-    ];
-    meta.description = "Tools for working with CSVs on the command line";
-  };
-
   jane_rope = janePackage {
     pname = "jane_rope";
     hash = "sha256-Lo4+ZUX9R2EGrz4BN+LqdJgVXB3hQqNifgwsjFC1Hfs=";
