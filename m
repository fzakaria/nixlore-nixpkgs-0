From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matrix-authentication-service: fix pnpmDeps hash
Date: Mon, 16 Nov 2026 14:05:50 +0000
Message-ID: <589038.patch.eb7f4f7a9ab6@nixpkgs.nixlore.dev>
In-Reply-To: <589038@nixpkgs.nixlore.dev>
References: <589038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589038/commits/eb7f4f7a9ab6b2ba56049929f33d8b4348ef082b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patches should be inherited for pnpmDeps, too.

(cherry picked from commit 324ebd0b8a08ba39669481e98745279dc47458f0)
---
 pkgs/by-name/ma/matrix-authentication-service/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
index 9719c86663d1..71332dc2f99e 100644
--- a/pkgs/by-name/ma/matrix-authentication-service/package.nix
+++ b/pkgs/by-name/ma/matrix-authentication-service/package.nix
@@ -40,10 +40,11 @@ rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
       pname
       version
       src
+      patches
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-nTBLC6nNbXWEQfM6WOabWwQiIC8dyjKF2Hj86PMG/fs=";
+    hash = "sha256-3p9VzPWxU/Hqw+OeIfehuzhOJ6TZfO9wSMfAjttPxGQ=";
   };
 
   pnpmRoot = "frontend";
