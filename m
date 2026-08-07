From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] am2rlauncher: fix version date
Date: Fri, 07 Aug 2026 01:26:53 +0000
Message-ID: <550063.patch.416f151ba2ef@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/416f151ba2ef248f5818ff143f4e9090c015dd12
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AM2R-Community-Developers/AM2RLauncher/commit/5d8b7d9b3de68e6215c10b9fd223b7f1d5e40dea was made at 2023-09-03
---
 pkgs/by-name/am/am2rlauncher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/am2rlauncher/package.nix b/pkgs/by-name/am/am2rlauncher/package.nix
index 313f2ea1fb07..db870315accc 100644
--- a/pkgs/by-name/am/am2rlauncher/package.nix
+++ b/pkgs/by-name/am/am2rlauncher/package.nix
@@ -48,7 +48,7 @@ let
 in
 buildDotnetModule {
   pname = "am2rlauncher";
-  version = "2.3.0-unstable-2023-11-08";
+  version = "2.3.0-unstable-2023-09-03";
 
   src = fetchFromGitHub {
     owner = "AM2R-Community-Developers";
