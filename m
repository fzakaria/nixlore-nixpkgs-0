From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adno: 1.0.9 -> 1.1.2
Date: Wed, 25 Nov 2026 12:41:54 +0000
Message-ID: <593039.patch.d9e538e09d4e@nixpkgs.nixlore.dev>
In-Reply-To: <593039@nixpkgs.nixlore.dev>
References: <593039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593039/commits/d9e538e09d4edc01b7f91bad58901b36ae096439
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adno/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adno/package.nix b/pkgs/by-name/ad/adno/package.nix
index 3fabe6cd52d2..b6079fd63f20 100644
--- a/pkgs/by-name/ad/adno/package.nix
+++ b/pkgs/by-name/ad/adno/package.nix
@@ -8,7 +8,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "adno";
-  version = "1.0.9";
+  version = "1.1.2";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -16,10 +16,10 @@ buildNpmPackage (finalAttrs: {
     owner = "adnodev";
     repo = "adno";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RN+Bu7+D5CkcQUAS/Ow3+N4HD+dKUqAezPk2/uPnNGw=";
+    hash = "sha256-u93asETeQKj1m6Qc7C4+8fTGv1uqRP3aeCZmEc33ObE=";
   };
 
-  npmDepsHash = "sha256-obGUjphHLMxxYqEgR4B4a/OMMTCOTHeTBHTral8dZQk=";
+  npmDepsHash = "sha256-N3bHVMWFqIQr4EiuY0MknpleCNrk7KzIkUk/agi2nJ4=";
 
   postInstall = ''
     mkdir -p "$out/bin" "$out/share/adno"
