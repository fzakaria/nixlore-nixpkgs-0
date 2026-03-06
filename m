From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_20: 20.20.0 -> 20.20.1
Date: Fri, 06 Mar 2026 22:50:35 +0000
Message-ID: <497390.patch.0fb0f024eecd@nixpkgs.nixlore.dev>
In-Reply-To: <497390@nixpkgs.nixlore.dev>
References: <497390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497390/commits/0fb0f024eecd0aa2c1bf962295c5fa119bb70035
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v20.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
index 977390b0dd67..8d201e3dc593 100644
--- a/pkgs/development/web/nodejs/v20.nix
+++ b/pkgs/development/web/nodejs/v20.nix
@@ -34,8 +34,8 @@ let
   ];
 in
 buildNodejs {
-  version = "20.20.0";
-  sha256 = "5294d9d2915620e819e6892fd7e545b98d650bad36dae54e6527eaac482add98";
+  version = "20.20.1";
+  sha256 = "e540efdd6750f838e867daf9ab9d90ea195423f915613d05d87105f4d2ecd186";
   patches = [
     ./configure-emulator.patch
     ./configure-armv6-vfpv2.patch
