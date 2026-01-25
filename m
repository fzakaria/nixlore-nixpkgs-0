From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] nodejs_22: 22.21.1 -> 22.22.0
Date: Sun, 25 Jan 2026 10:00:03 +0000
Message-ID: <483601.patch.f05b9a4f298d@nixpkgs.nixlore.dev>
In-Reply-To: <483601@nixpkgs.nixlore.dev>
References: <483601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483601/commits/f05b9a4f298de3af84295bd12e82936886d8f94c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f3dfef5ce7283255d11e2327b9fdf08c660dabe8)
---
 pkgs/development/web/nodejs/v22.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
index a9be2fdad4b3..cfc4f014fa1d 100644
--- a/pkgs/development/web/nodejs/v22.nix
+++ b/pkgs/development/web/nodejs/v22.nix
@@ -23,8 +23,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "22.21.1";
-  sha256 = "487d73fd4db00dc2420d659a8221b181a7937fbc5bc73f31c30b1680ad6ded6a";
+  version = "22.22.0";
+  sha256 = "4c138012bb5352f49822a8f3e6d1db71e00639d0c36d5b6756f91e4c6f30b683";
   patches =
     (
       if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
