From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] workstyle: fix version date
Date: Fri, 07 Aug 2026 01:26:37 +0000
Message-ID: <550063.patch.1efe270f5816@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/1efe270f5816ca79a6bfa7484cfe30380a7f3d98
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pierrechevalier83/workstyle/commit/8bde72d9a9dd67e0fc7c0545faca53df23ed3753 was made at 2023-04-15
---
 pkgs/by-name/wo/workstyle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/workstyle/package.nix b/pkgs/by-name/wo/workstyle/package.nix
index 27ca6ad8e051..5d482de1a6df 100644
--- a/pkgs/by-name/wo/workstyle/package.nix
+++ b/pkgs/by-name/wo/workstyle/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage {
   pname = "workstyle";
-  version = "unstable-2023-08-23";
+  version = "unstable-2023-04-15";
 
   src = fetchFromGitHub {
     owner = "pierrechevalier83";
