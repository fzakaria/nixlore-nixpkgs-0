From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_22: 22.17.0 -> 22.17.1
Date: Mon, 21 Jul 2025 07:32:03 +0000
Message-ID: <427084.patch.21e9d9446e57@nixpkgs.nixlore.dev>
In-Reply-To: <427084@nixpkgs.nixlore.dev>
References: <427084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427084/commits/21e9d9446e575aa878338d3f9150bb63318d2b9e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 963502fbdefdfa5f289a780d4d7ff0df2a1cb5c4)
---
 pkgs/development/web/nodejs/v22.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
index 6110bbed9e63..ff3655c4db56 100644
--- a/pkgs/development/web/nodejs/v22.nix
+++ b/pkgs/development/web/nodejs/v22.nix
@@ -21,8 +21,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "22.17.0";
-  sha256 = "7a3ef2aedb905ea7926e5209157266e2376a5db619d9ac0cba3c967f6f5db4f9";
+  version = "22.17.1";
+  sha256 = "327415fd76fcebb98133bf56e2d90e3ac048b038fac2676f03b6db91074575b9";
   patches =
     (
       if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
