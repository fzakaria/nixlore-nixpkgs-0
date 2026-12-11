From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firebase-tools: 15.37.0 -> 15.39.0
Date: Fri, 11 Dec 2026 08:15:24 +0000
Message-ID: <600675.patch.de557943ba37@nixpkgs.nixlore.dev>
In-Reply-To: <600675@nixpkgs.nixlore.dev>
References: <600675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600675/commits/de557943ba37c7e68cdecd8131295635e0639f15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firebase-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/firebase-tools/package.nix b/pkgs/by-name/fi/firebase-tools/package.nix
index 0a254912e824..5cbaafbb4933 100644
--- a/pkgs/by-name/fi/firebase-tools/package.nix
+++ b/pkgs/by-name/fi/firebase-tools/package.nix
@@ -10,18 +10,18 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "firebase-tools";
-  version = "15.37.0";
+  version = "15.39.0";
 
   src = fetchFromGitHub {
     owner = "firebase";
     repo = "firebase-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xwRCIqYyFEUZXCSfH4MKEKPJK5Xsulnk/REe81yz830=";
+    hash = "sha256-bk6dlDR3ggl6OZO1qfUU4RtX+DJzLegNV3mHiCB4Fz4=";
   };
 
   npmDepsFetcherVersion = 2;
 
-  npmDepsHash = "sha256-uakZxFK2KAdGqpz9e8tJDY0yEHcN6maegVLBvEtpdBQ=";
+  npmDepsHash = "sha256-mKoJyOTllsCKwcm/UzZ73HT9pLFGurGvoMy2x6veZ/0=";
 
   # No more package-lock.json in upstream src
   postPatch = ''
