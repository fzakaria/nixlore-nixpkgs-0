From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autobrr: drop unused typescript
Date: Sun, 06 Sep 2026 12:43:13 +0000
Message-ID: <560532.patch.e2384126739c@nixpkgs.nixlore.dev>
In-Reply-To: <560532@nixpkgs.nixlore.dev>
References: <560532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560532/commits/e2384126739c5eb0d1dfab2554ee8277433754d7
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autobrr/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
index a03653c87d65..408fc6f02273 100644
--- a/pkgs/by-name/au/autobrr/package.nix
+++ b/pkgs/by-name/au/autobrr/package.nix
@@ -10,7 +10,6 @@
   pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
-  typescript_5,
   versionCheckHook,
 }:
 
@@ -32,7 +31,6 @@ let
       nodejs
       pnpmConfigHook
       pnpm_11
-      typescript_5
     ];
 
     sourceRoot = "${src.name}/web";
