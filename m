From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asyncapi: 6.0.0 -> 6.0.2
Date: Sat, 06 Jun 2026 06:37:49 +0000
Message-ID: <528674.patch.f3e262f56794@nixpkgs.nixlore.dev>
In-Reply-To: <528674@nixpkgs.nixlore.dev>
References: <528674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528674/commits/f3e262f5679489a28119ee385aefc8eb5b5c904a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asyncapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asyncapi/package.nix b/pkgs/by-name/as/asyncapi/package.nix
index 17ccdbac817e..c6dac2c6e776 100644
--- a/pkgs/by-name/as/asyncapi/package.nix
+++ b/pkgs/by-name/as/asyncapi/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "asyncapi";
-  version = "6.0.0";
+  version = "6.0.2";
 
   src = fetchFromGitHub {
     owner = "asyncapi";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AvEzwUMXZZRexlcYbD4iW2GYmndN0usFxYJclXst57g=";
+    hash = "sha256-SMjxuMI2PL8NG4MaC8jLMMzNAt6Bry1zeZYj7FZMEnY=";
   };
 
-  npmDepsHash = "sha256-f+1KRqPIufMoSv6pa7CAd8fvG8uigNjr6QE6leVCtUI=";
+  npmDepsHash = "sha256-BqLXJX3rkaY+bKaR8sYAUSe1LgkugsAZ3iFCBuCseeo=";
 
   env.PUPPETEER_SKIP_DOWNLOAD = "true";
 
