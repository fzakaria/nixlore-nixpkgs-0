From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quint: 0.29.1 -> 0.30.0
Date: Tue, 20 Jan 2026 20:40:24 +0000
Message-ID: <482067.patch.2fe650d62557@nixpkgs.nixlore.dev>
In-Reply-To: <482067@nixpkgs.nixlore.dev>
References: <482067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482067/commits/2fe650d6255794c895bb8c3d00a3b1bbb8415a67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quint/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/quint/package.nix b/pkgs/by-name/qu/quint/package.nix
index 64321ff81b4c..598c48f9ec7c 100644
--- a/pkgs/by-name/qu/quint/package.nix
+++ b/pkgs/by-name/qu/quint/package.nix
@@ -17,9 +17,9 @@
 }:
 
 let
-  version = "0.29.1";
+  version = "0.30.0";
   apalacheVersion = "0.51.1";
-  evaluatorVersion = "0.3.0";
+  evaluatorVersion = "0.4.0";
 
   metaCommon = {
     description = "Formal specification language with TLA+ semantics";
@@ -33,7 +33,7 @@ let
     owner = "informalsystems";
     repo = "quint";
     tag = "v${version}";
-    hash = "sha256-lnvtyL4GKOyKdBDC5vevx5LgaiB7xTkfuN1rRTxKyv4=";
+    hash = "sha256-4gZUGw5T4iVbg7IWkXXIpSib/dPVXhK6Srt1kNewPGA=";
   };
 
   # Build the Quint CLI from source
@@ -43,7 +43,7 @@ let
 
     sourceRoot = "${src.name}/quint";
 
-    npmDepsHash = "sha256-CBwovC7PTdjJHwL9lKRlJbl8rNjd9J3hVBFJz24+cbw=";
+    npmDepsHash = "sha256-qmekskqCePyI/k1AaBRVfc6q6SQNCA4K61E6GxfsAUI=";
 
     npmBuildScript = "compile";
 
