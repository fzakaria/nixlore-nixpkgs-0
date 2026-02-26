From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/67] gale: migrate from fetcherVersion = 1 to fetcherVersion = 3
Date: Thu, 26 Feb 2026 01:46:12 +0000
Message-ID: <494210.patch.fe90b2a2fdd6@nixpkgs.nixlore.dev>
In-Reply-To: <494210@nixpkgs.nixlore.dev>
References: <494210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494210/commits/fe90b2a2fdd623a5def6dedba91149f002a0593d
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gale/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gale/package.nix b/pkgs/by-name/ga/gale/package.nix
index 9d9ae80832a5..d800931c3ce3 100644
--- a/pkgs/by-name/ga/gale/package.nix
+++ b/pkgs/by-name/ga/gale/package.nix
@@ -40,8 +40,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       patches
       ;
     pnpm = pnpm_10;
-    fetcherVersion = 1;
-    hash = "sha256-ILhAhpY9a50a0KKWs5Y+G3jDyWuySHw8QcOJlYePzmc=";
+    fetcherVersion = 3;
+    hash = "sha256-11ga9j/5QYovpd23MMjnRzdD5Ri19nrFAotHpMV3mgU=";
   };
 
   postPatch = ''
