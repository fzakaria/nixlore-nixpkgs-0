From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_26: 26.14.0 -> 26.15.0
Date: Wed, 09 Dec 2026 09:21:50 +0000
Message-ID: <599761.patch.d82dfb1f8acf@nixpkgs.nixlore.dev>
In-Reply-To: <599761@nixpkgs.nixlore.dev>
References: <599761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599761/commits/d82dfb1f8acfdea381d0b2dc8452388f7fff10dd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 39b9be0d63a0de7002f3820418aff8a0c94174b1)
---
 pkgs/development/web/nodejs/v26.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v26.nix b/pkgs/development/web/nodejs/v26.nix
index dcc0fca5763a..832f21221928 100644
--- a/pkgs/development/web/nodejs/v26.nix
+++ b/pkgs/development/web/nodejs/v26.nix
@@ -19,8 +19,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "26.14.0";
-  sha256 = "41986f2c0cca26730f1861865b4f2ef51b15abc16865f564ca20f87010aad622";
+  version = "26.15.0";
+  sha256 = "b41e7fba2d7ecb25d3a6155bb6a4308023ac1df783e05ae078d3e24340235f4b";
   patches =
     (lib.optional (!(stdenv.hostPlatform.emulatorAvailable buildPackages)) (fetchpatch2 {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/2f0c31bffdb59fb224387e35134a6d5e09a81d57/package/nodejs/nodejs-src/0003-include-obj-name-in-shared-intermediate.patch";
