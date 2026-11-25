From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matomo: 5.14.2 -> 6.0.0
Date: Wed, 25 Nov 2026 18:22:09 +0000
Message-ID: <593211.patch.4e04ed924a7d@nixpkgs.nixlore.dev>
In-Reply-To: <593211@nixpkgs.nixlore.dev>
References: <593211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593211/commits/4e04ed924a7dd015ce032296dbbf60ef832bc215
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matomo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
index 776e7fb05843..fa5b9360cc8a 100644
--- a/pkgs/by-name/ma/matomo/package.nix
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "matomo";
-  version = "5.14.2";
+  version = "6.0.0";
 
   src = fetchurl {
     url = "https://builds.matomo.org/matomo-${finalAttrs.version}.tar.gz";
-    hash = "sha256-dpmCFjwWd8/SNJDyDa/7qm0NObMoRDmdv7rLokV/77c=";
+    hash = "sha256-msGW+O4S4mHCUdr0ndHGRBcZe70YKDKAaYo/zKc1QfA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
