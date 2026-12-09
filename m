From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_27: 27.0.0-alpha.0.2.0 -> 27.0.0-alpha.0.3.0
Date: Wed, 09 Dec 2026 23:40:23 +0000
Message-ID: <600098.patch.3cb94bd30529@nixpkgs.nixlore.dev>
In-Reply-To: <600098@nixpkgs.nixlore.dev>
References: <600098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600098/commits/3cb94bd305297be5c4ff9d8c42203ff674db1909
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v27.nix b/pkgs/development/web/nodejs/v27.nix
index a222cb4029aa..b0a196646db2 100644
--- a/pkgs/development/web/nodejs/v27.nix
+++ b/pkgs/development/web/nodejs/v27.nix
@@ -19,8 +19,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "27.0.0-alpha.0.2.0";
-  sha256 = "48b176e46d47bad76774a17bf5b5cb74651fe9dc80adbf60ecca8b4b7933592c";
+  version = "27.0.0-alpha.0.3.0";
+  sha256 = "88f3eca2fff741d81d26eb11876b1e2979732b73d14ddac4dd6f8bf49e7d2eda";
   patches =
     (lib.optional (!(stdenv.hostPlatform.emulatorAvailable buildPackages)) (fetchpatch2 {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/2f0c31bffdb59fb224387e35134a6d5e09a81d57/package/nodejs/nodejs-src/0003-include-obj-name-in-shared-intermediate.patch";
