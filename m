From: "hnk" <hnkNkm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mojo: update Bazel vendor hash
Date: Sat, 29 Aug 2026 04:09:50 +0000
Message-ID: <557600.patch.440216436b46@nixpkgs.nixlore.dev>
In-Reply-To: <557600@nixpkgs.nixlore.dev>
References: <557600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557600/commits/440216436b46cd4a6ae0390bf0e563f7cbf0a577
X-GitHub-Login: hnkNkm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recomputed against current master. The previous hash was taken on the
August nixos-unstable pin and no longer matches ofborg.
---
 pkgs/by-name/mo/mojo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mojo/package.nix b/pkgs/by-name/mo/mojo/package.nix
index 1d1ace67a59f..82c3047ea199 100644
--- a/pkgs/by-name/mo/mojo/package.nix
+++ b/pkgs/by-name/mo/mojo/package.nix
@@ -349,7 +349,7 @@ let
     '';
 
     fetchAttrs = {
-      sha256 = "sha256-TMNPis92MOPq1HvTlEZCgb3dgDaKT1bkJAgZ+1U/r5g=";
+      sha256 = "sha256-LVGQYGknsGxGqYzOXtCBFLNhnkhe6RD+pvRZI3Y5Pqs=";
       # Top-level doInstallCheck would otherwise run against the deps tarball.
       doInstallCheck = false;
       # buildBazelPackage forces allowedRequisites on the FOD; discard leftover
