From: "Apika Luca" <bjqf0724@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockroachdb: 23.1.14 -> 25.4.2
Date: Mon, 05 Jan 2026 04:28:08 +0000
Message-ID: <477037.patch.903ad845beba@nixpkgs.nixlore.dev>
In-Reply-To: <477037@nixpkgs.nixlore.dev>
References: <477037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477037/commits/903ad845bebae304ebbe75444c8cd7707531fabf
X-GitHub-Login: Brayan-724
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockroachdb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cockroachdb/package.nix b/pkgs/by-name/co/cockroachdb/package.nix
index f906d89fd494..61fbd6c3597f 100644
--- a/pkgs/by-name/co/cockroachdb/package.nix
+++ b/pkgs/by-name/co/cockroachdb/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "23.1.14";
+  version = "25.4.2";
   pname = "cockroachdb";
 
   # For several reasons building cockroach from source has become
@@ -18,11 +18,11 @@ let
   srcs = {
     aarch64-linux = fetchzip {
       url = "https://binaries.cockroachdb.com/cockroach-v${version}.linux-arm64.tgz";
-      hash = "sha256-cwczzmSKKQs/DN6WZ/FF6nJC82Pu47akeDqWdBMgdz0=";
+      hash = "sha256-EyVCPJ+kIrR5LDteFsgJ7/L28/n+NiUnP7H1mCPC5nQ=";
     };
     x86_64-linux = fetchzip {
       url = "https://binaries.cockroachdb.com/cockroach-v${version}.linux-amd64.tgz";
-      hash = "sha256-goCBE+zv9KArdoMsI48rlISurUM0bL/l1OEYWQKqzv0=";
+      hash = "sha256-+ltnhAFh4z3TrMr1FQ+WT8CAiep4/m7b7OxbhfSFAPk=";
     };
   };
   src =
