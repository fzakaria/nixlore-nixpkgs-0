From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quint: 0.33.1 -> 0.35.0
Date: Mon, 23 Nov 2026 23:00:15 +0000
Message-ID: <592314.patch.7cb40d5c8ad5@nixpkgs.nixlore.dev>
In-Reply-To: <592314@nixpkgs.nixlore.dev>
References: <592314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592314/commits/7cb40d5c8ad5f1ff9471997e44701cc2a242cb24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quint/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/quint/package.nix b/pkgs/by-name/qu/quint/package.nix
index c3dbd92523c6..3f7849e0c1d6 100644
--- a/pkgs/by-name/qu/quint/package.nix
+++ b/pkgs/by-name/qu/quint/package.nix
@@ -18,9 +18,9 @@
 }:
 
 let
-  version = "0.33.1";
+  version = "0.35.0";
   apalacheVersion = "0.62.4";
-  evaluatorVersion = "0.7.1";
+  evaluatorVersion = "0.8.0";
 
   metaCommon = {
     description = "Formal specification language with TLA+ semantics";
@@ -34,7 +34,7 @@ let
     owner = "quint-co";
     repo = "quint";
     tag = "v${version}";
-    hash = "sha256-F0Yj9e+qTOlj6RzspvkEhilXC6pFHvISBRLgvJmon7I=";
+    hash = "sha256-JUddMFMHoCHRcADCbGKNLz5FdfNpNVm8B9vx1UgNJaI=";
   };
 
   # Build the Quint CLI from source
@@ -44,7 +44,7 @@ let
 
     sourceRoot = "${src.name}/quint";
 
-    npmDepsHash = "sha256-Bk21CfCh1xsY1cIYnSQfxxcpVkRbBg5EfGbFvJlTcvE=";
+    npmDepsHash = "sha256-2/jSErJ1uQpsmn5bke3G5vwx4Epc59vw8unGYB9gazo=";
 
     npmBuildScript = "compile";
 
