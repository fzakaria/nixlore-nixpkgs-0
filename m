From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recon: 1.1.3 -> 1.1.4
Date: Mon, 30 Nov 2026 17:05:30 +0000
Message-ID: <595671.patch.48dad1c1c416@nixpkgs.nixlore.dev>
In-Reply-To: <595671@nixpkgs.nixlore.dev>
References: <595671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595671/commits/48dad1c1c41671f5c5d437c1a5c9d924b48e21ac
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/recon/package.nix b/pkgs/by-name/re/recon/package.nix
index 3b75c1eb958b..c24fde3e0324 100644
--- a/pkgs/by-name/re/recon/package.nix
+++ b/pkgs/by-name/re/recon/package.nix
@@ -9,13 +9,13 @@
 
 flutter347.buildFlutterApplication (finalAttrs: {
   pname = "recon";
-  version = "1.1.3";
+  version = "1.1.4";
 
   src = fetchFromGitHub {
     owner = "Nutcake";
     repo = "Recon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-smXV3F8+WzjWXx6KMUS4IhNH6sluCCEQIOkB3eysbPQ=";
+    hash = "sha256-2Yu1QrmcSAW8Rwtc0/+qVXn0NlgG36ef49cMVuBQtiU=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
