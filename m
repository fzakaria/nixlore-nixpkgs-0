From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] nodejs_27: 27.0.0-alpha.0.1.0 -> 27.0.0-alpha.0.1.1
Date: Mon, 16 Nov 2026 14:53:13 +0000
Message-ID: <589054.patch.2845c59fc82d@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/2845c59fc82da0257dcd87bfe01336a91cf460b9
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v27.nix b/pkgs/development/web/nodejs/v27.nix
index c044815beae2..773d643357f9 100644
--- a/pkgs/development/web/nodejs/v27.nix
+++ b/pkgs/development/web/nodejs/v27.nix
@@ -19,8 +19,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "27.0.0-alpha.0.1.0";
-  sha256 = "01781f9193340d95c859c32150c71adb82ce79640117e6179003ea13f2cdf894";
+  version = "27.0.0-alpha.0.1.1";
+  sha256 = "39c4a870ab63d403ee86af9847f40c192b845d2cc960234b3583c3d58bbf192e";
   patches =
     (lib.optional (!(stdenv.hostPlatform.emulatorAvailable buildPackages)) (fetchpatch2 {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/2f0c31bffdb59fb224387e35134a6d5e09a81d57/package/nodejs/nodejs-src/0003-include-obj-name-in-shared-intermediate.patch";
