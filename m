From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_27: 27.0.0-alpha.0.1.1 -> 27.0.0-alpha.0.2.0
Date: Thu, 26 Nov 2026 12:54:05 +0000
Message-ID: <593604.patch.435ebba1e3f5@nixpkgs.nixlore.dev>
In-Reply-To: <593604@nixpkgs.nixlore.dev>
References: <593604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593604/commits/435ebba1e3f5f9546b1eb64b536164e71e45cbee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8c27b3998fff474a0473ccef5cfebb43ac241441)
---
 pkgs/development/web/nodejs/v27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v27.nix b/pkgs/development/web/nodejs/v27.nix
index 773d643357f9..a222cb4029aa 100644
--- a/pkgs/development/web/nodejs/v27.nix
+++ b/pkgs/development/web/nodejs/v27.nix
@@ -19,8 +19,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "27.0.0-alpha.0.1.1";
-  sha256 = "39c4a870ab63d403ee86af9847f40c192b845d2cc960234b3583c3d58bbf192e";
+  version = "27.0.0-alpha.0.2.0";
+  sha256 = "48b176e46d47bad76774a17bf5b5cb74651fe9dc80adbf60ecca8b4b7933592c";
   patches =
     (lib.optional (!(stdenv.hostPlatform.emulatorAvailable buildPackages)) (fetchpatch2 {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/2f0c31bffdb59fb224387e35134a6d5e09a81d57/package/nodejs/nodejs-src/0003-include-obj-name-in-shared-intermediate.patch";
