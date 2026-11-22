From: "frectonz" <fraol0912@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_when: 0.1.10 -> 0.1.11
Date: Sun, 22 Nov 2026 18:03:17 +0000
Message-ID: <591801.patch.f229a831a8bb@nixpkgs.nixlore.dev>
In-Reply-To: <591801@nixpkgs.nixlore.dev>
References: <591801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591801/commits/f229a831a8bb45536d1bae0bf8e9e73d617ef2bf
X-GitHub-Login: frectonz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_when.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_when.nix b/pkgs/servers/sql/postgresql/ext/pg_when.nix
index 2ddb805b6b66..2e26c06149f7 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_when.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_when.nix
@@ -1,6 +1,6 @@
 {
   buildPgrxExtension,
-  cargo-pgrx_0_18_0,
+  cargo-pgrx_0_19_1,
   fetchFromGitHub,
   lib,
   nix-update-script,
@@ -10,19 +10,19 @@
 }:
 buildPgrxExtension (finalAttrs: {
   inherit postgresql;
-  cargo-pgrx = cargo-pgrx_0_18_0;
+  cargo-pgrx = cargo-pgrx_0_19_1;
 
   pname = "pg_when";
-  version = "0.1.10";
+  version = "0.1.11";
 
   src = fetchFromGitHub {
     owner = "frectonz";
     repo = "pg-when";
     tag = finalAttrs.version;
-    hash = "sha256-2+YCxOB3Svl1DY4mNQg4giks8/fagHAXQ0K16PR96hM=";
+    hash = "sha256-XNQY0og2ywLmy8F/jUQglJyL/s1lvL28ij32WFLEvyc=";
   };
 
-  cargoHash = "sha256-pHY71+egTX9AU8nNeDHCymmaFsz+2JYmRGqKq4uT7w4=";
+  cargoHash = "sha256-iF8BH8oaWtDF5yC//p1eE9gvrYE0hZkGAnAiGljtnI4=";
 
   # pgrx tests try to install the extension into the postgresql nix store
   doCheck = false;
