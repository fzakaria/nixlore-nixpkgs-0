From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinball: fix versioning
Date: Thu, 26 Mar 2026 19:54:43 +0000
Message-ID: <503837.patch.130633355300@nixpkgs.nixlore.dev>
In-Reply-To: <503837@nixpkgs.nixlore.dev>
References: <503837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503837/commits/13063335530060af620b735c2c710631e36c0cc0
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the version string pointed at a 2020 tag, while the latest tag before
the used commit was set in 2023
---
 pkgs/by-name/pi/pinball/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pinball/package.nix b/pkgs/by-name/pi/pinball/package.nix
index a92b3c0951cb..7c272ba7931f 100644
--- a/pkgs/by-name/pi/pinball/package.nix
+++ b/pkgs/by-name/pi/pinball/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation {
   pname = "pinball";
-  version = "0.3.20201218-unstable-2024-11-14";
+  version = "0.3.20230219-unstable-2024-11-14";
 
   src = fetchFromGitHub {
     owner = "adoptware";
