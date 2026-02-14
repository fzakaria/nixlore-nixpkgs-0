From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_24: 24.13.0 -> 24.13.1
Date: Sat, 14 Feb 2026 14:40:24 +0000
Message-ID: <490405.patch.24dbf3acc57d@nixpkgs.nixlore.dev>
In-Reply-To: <490405@nixpkgs.nixlore.dev>
References: <490405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490405/commits/24dbf3acc57d988d30c1ee15cc9617ad2f1752e5
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e4e7dbe673bca03e63e6ad10def043a7ea9bf248)
---
 pkgs/development/web/nodejs/v24.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
index 2c12d24d5135..673f41d892f4 100644
--- a/pkgs/development/web/nodejs/v24.nix
+++ b/pkgs/development/web/nodejs/v24.nix
@@ -25,8 +25,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "24.13.0";
-  sha256 = "320fe909cbb347dcf516201e4964ef177b8138df9a7f810d0d54950481b3158b";
+  version = "24.13.1";
+  sha256 = "b227bc868fb5e9ec8670620e2b25530eb12c17d43e6c7bc51bb38a660684192d";
   patches =
     (
       if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
