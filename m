From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.mushroom: 5.3.0 -> 5.4.0
Date: Fri, 04 Dec 2026 20:39:48 +0000
Message-ID: <597645.patch.13d419444955@nixpkgs.nixlore.dev>
In-Reply-To: <597645@nixpkgs.nixlore.dev>
References: <597645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597645/commits/13d4194449551747fa73643447c6bf655dacbe74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/mushroom/package.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix
index 999e0f2079ae..6f885ff62f68 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "mushroom";
-  version = "5.3.0";
+  version = "5.4.0";
 
   src = fetchFromGitHub {
     owner = "piitaya";
     repo = "lovelace-mushroom";
     rev = "v${version}";
-    hash = "sha256-Pi7Mnv2gdCUevxlaSA0deFidyOfNPvDKPbBRal7KtW0=";
+    hash = "sha256-4jlzdOW7Kroi48Rz5sfGd56nEiBqSpc0Cj4QcwrCDvY=";
   };
 
-  npmDepsHash = "sha256-ci9xks8061f/yyxKnGDAzknXFm+po0J4jaNDLdJ0HsM=";
+  npmDepsHash = "sha256-BIBlM/Bs3Jbjyw9FLI5+3e9zJ/qp0oiqh7VzQ4FSlzM=";
 
   installPhase = ''
     runHook preInstall
