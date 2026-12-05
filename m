From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-update: 1.17.0 -> 1.17.1
Date: Sat, 05 Dec 2026 08:10:08 +0000
Message-ID: <597839.patch.00632aefdf65@nixpkgs.nixlore.dev>
In-Reply-To: <597839@nixpkgs.nixlore.dev>
References: <597839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597839/commits/00632aefdf65c7dbe5e42c7a0519dc5a59b48655
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Mic92/nix-update/releases/tag/v1.17.1
Diff: https://github.com/Mic92/nix-update/compare/v1.17.0...v1.17.1
---
 pkgs/by-name/ni/nix-update/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nix-update/package.nix b/pkgs/by-name/ni/nix-update/package.nix
index 16f4f3eb1712..745fc749d5c7 100644
--- a/pkgs/by-name/ni/nix-update/package.nix
+++ b/pkgs/by-name/ni/nix-update/package.nix
@@ -12,14 +12,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nix-update";
-  version = "1.17.0";
+  version = "1.17.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "nix-update";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TCOhUWb53V3nrJRD3JuADly1U9fNi0Z79QMcjhbefHg=";
+    hash = "sha256-jl+wgLr2KdxZ5bkRR41SfYQTHIqOd9AkihZpa+5FEbM=";
   };
 
   build-system = [ python3Packages.hatchling ];
