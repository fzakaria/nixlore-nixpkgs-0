From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-authentication-service: fix pnpmDeps hash
Date: Mon, 16 Nov 2026 14:24:02 +0000
Message-ID: <589047.patch.324ebd0b8a08@nixpkgs.nixlore.dev>
In-Reply-To: <589047@nixpkgs.nixlore.dev>
References: <589047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589047/commits/324ebd0b8a08ba39669481e98745279dc47458f0
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patches should be inherited for pnpmDeps, too.
---
 pkgs/by-name/ma/matrix-authentication-service/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
index 5be4caad7aea..ab6fce826541 100644
--- a/pkgs/by-name/ma/matrix-authentication-service/package.nix
+++ b/pkgs/by-name/ma/matrix-authentication-service/package.nix
@@ -42,10 +42,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
