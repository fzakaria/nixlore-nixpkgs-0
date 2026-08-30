From: =?utf-8?q?Gerg=C5=91_Gutyina?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] qui: update pnpmDeps' fetcherVersion from 3 to 4 (#524812)
Date: Sun, 30 Aug 2026 17:40:23 +0000
Message-ID: <558116.patch.10f86a3018d4@nixpkgs.nixlore.dev>
In-Reply-To: <558116@nixpkgs.nixlore.dev>
References: <558116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558116/commits/10f86a3018d439e8c11c4194d728e9dd79ce7ceb
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dfaed94c72b954e4501c0c69ec9ce41f2d2cc47a)
---
 pkgs/by-name/qu/qui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index c65693f43fc8..6454cfbff46a 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -43,8 +43,8 @@ buildGo126Module (finalAttrs: {
         sourceRoot
         ;
       pnpm = pnpm_11;
-      fetcherVersion = 3;
-      hash = "sha256-OEr5uyMnwP1TkSxRFNaopB9AAx2OVE7lNEzGyQwF6kc=";
+      fetcherVersion = 4;
+      hash = "sha256-vTVZItC5SUocdw+fHbbGM/v+CHKaB45dc2mUh4Jy8K8=";
     };
 
     postBuild = ''
