From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rquickshare: migrate from fetcherVersion = 1 to fetcherVersion = 3
Date: Thu, 05 Mar 2026 11:19:00 +0000
Message-ID: <496859.patch.51a579784d26@nixpkgs.nixlore.dev>
In-Reply-To: <496859@nixpkgs.nixlore.dev>
References: <496859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496859/commits/51a579784d26142b781b822ca11845e8b862d561
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 07af3796c590107c4915496fd16afaa05b8f83ad)
---
 pkgs/by-name/rq/rquickshare/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
index 1b929c13e805..b20675beb894 100644
--- a/pkgs/by-name/rq/rquickshare/package.nix
+++ b/pkgs/by-name/rq/rquickshare/package.nix
@@ -50,8 +50,8 @@ rustPlatform.buildRustPackage rec {
       ;
     pnpm = pnpm_9;
     postPatch = "cd ${pnpmRoot}";
-    fetcherVersion = 1;
-    hash = "sha256-VbdMaIEL1e+0U+ny4qbk1Mmkuc3cahKakKKYowCBK5Q=";
+    fetcherVersion = 3;
+    hash = "sha256-ESm7YVVbsfjpgYeNf3aVhJawpWhbeNdo0u7cBzLmEMw=";
   };
 
   cargoRoot = "app/main/src-tauri";
