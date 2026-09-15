From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asyncapi: 6.0.2 -> 6.1.0
Date: Tue, 15 Sep 2026 06:30:45 +0000
Message-ID: <563457.patch.b50bc66974cd@nixpkgs.nixlore.dev>
In-Reply-To: <563457@nixpkgs.nixlore.dev>
References: <563457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563457/commits/b50bc66974cdab5f19f593979b7c86658093af89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asyncapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asyncapi/package.nix b/pkgs/by-name/as/asyncapi/package.nix
index c6dac2c6e776..cb9deb0d5e79 100644
--- a/pkgs/by-name/as/asyncapi/package.nix
+++ b/pkgs/by-name/as/asyncapi/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "asyncapi";
-  version = "6.0.2";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "asyncapi";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SMjxuMI2PL8NG4MaC8jLMMzNAt6Bry1zeZYj7FZMEnY=";
+    hash = "sha256-koaqVsTcfV/LhowKLKtWFZ5PpTcxwPVhLOr9raK9p4I=";
   };
 
-  npmDepsHash = "sha256-BqLXJX3rkaY+bKaR8sYAUSe1LgkugsAZ3iFCBuCseeo=";
+  npmDepsHash = "sha256-NPqK2x4I4rfniVcLU56qNXwF1AY0dOhayai7Uc7ajc8=";
 
   env.PUPPETEER_SKIP_DOWNLOAD = "true";
 
