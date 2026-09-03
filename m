From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authelia: 4.39.20 -> 4.39.22
Date: Thu, 03 Sep 2026 10:26:21 +0000
Message-ID: <559481.patch.e04c3bff9d92@nixpkgs.nixlore.dev>
In-Reply-To: <559481@nixpkgs.nixlore.dev>
References: <559481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559481/commits/e04c3bff9d92f97b7e3e48e3bd5cf380d280d088
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authelia/package.nix | 6 ++----
 pkgs/by-name/au/authelia/sources.nix | 8 ++++----
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/au/authelia/package.nix b/pkgs/by-name/au/authelia/package.nix
index fff57cfd7e5c..1f2ae3f8ea85 100644
--- a/pkgs/by-name/au/authelia/package.nix
+++ b/pkgs/by-name/au/authelia/package.nix
@@ -6,7 +6,7 @@
   pnpmConfigHook,
   pnpm_11,
   fetchFromGitHub,
-  buildGo126Module,
+  buildGo127Module,
   installShellFiles,
   callPackage,
   nixosTests,
@@ -22,9 +22,7 @@
 }:
 
 let
-  pnpm = pnpm_11;
-
-  buildGoModule = buildGo126Module;
+  buildGoModule = buildGo127Module;
 
   inherit (import ./sources.nix { inherit fetchFromGitHub; })
     pname
diff --git a/pkgs/by-name/au/authelia/sources.nix b/pkgs/by-name/au/authelia/sources.nix
index f5aa7aacb94c..5f08fe65c925 100644
--- a/pkgs/by-name/au/authelia/sources.nix
+++ b/pkgs/by-name/au/authelia/sources.nix
@@ -1,14 +1,14 @@
 { fetchFromGitHub }:
 rec {
   pname = "authelia";
-  version = "4.39.20";
+  version = "4.39.22";
 
   src = fetchFromGitHub {
     owner = "authelia";
     repo = "authelia";
     rev = "v${version}";
-    hash = "sha256-JjpfNQsqtmSKXj14fQUJsiTgfkAlSHDfqUC/x+bE+fc=";
+    hash = "sha256-6mKS+U0Leac2vcHRTMIAKfqr78NQUCMBiW76z4H/STw=";
   };
-  vendorHash = "sha256-dZjsYqw/ABEn1y6tZgSjbmqamO4U20Ljj/dQMFruVjU=";
-  pnpmDepsHash = "sha256-JeRolDKVf2EInZVAt/HpkurzgDcE592jF5stJ+qZY9U=";
+  vendorHash = "sha256-8ftsYIEMkoM3emW0d6E3cOv3hUQDLZcSBDEy8NvwNcY=";
+  pnpmDepsHash = "sha256-ngHVlFIQuUY+D54CDZ7FIlu13UjGr3zcdTvKryntVhQ=";
 }
