From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vikunja: use pnpm fetcherVersion 3
Date: Wed, 25 Mar 2026 19:34:14 +0000
Message-ID: <503483.patch.118a0e6cbdf3@nixpkgs.nixlore.dev>
In-Reply-To: <503483@nixpkgs.nixlore.dev>
References: <503483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503483/commits/118a0e6cbdf396c552838d469a5c9be1065ad09a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ea5705c09349a29dac144a6f6cdd156048f9b592)
---
 pkgs/by-name/vi/vikunja/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index be966b41b31d..5dcfb4539af0 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -36,8 +36,8 @@ let
         sourceRoot
         ;
       pnpm = pnpm_10;
-      fetcherVersion = 1;
-      hash = "sha256-j84UVbLIqPz56Djy0vafhAOn9ZFM+kuTcBhfYZBYEDI=";
+      fetcherVersion = 3;
+      hash = "sha256-5eTw3W5cmdD8dEfZyJ+2cUBMbkPhF1S5gJMEojJYV2w=";
     };
 
     nativeBuildInputs = [
