From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.mushroom: 5.2.3 -> 5.3.0
Date: Thu, 12 Nov 2026 19:54:57 +0000
Message-ID: <587338.patch.d70f4a16c3a2@nixpkgs.nixlore.dev>
In-Reply-To: <587338@nixpkgs.nixlore.dev>
References: <587338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587338/commits/d70f4a16c3a261d79d9958a0aec7d0cd4787ec8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/mushroom/package.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix
index 7127d7e39187..999e0f2079ae 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "mushroom";
-  version = "5.2.3";
+  version = "5.3.0";
 
   src = fetchFromGitHub {
     owner = "piitaya";
     repo = "lovelace-mushroom";
     rev = "v${version}";
-    hash = "sha256-ujK7xMcfNjTzPYZ5wfwcGPbPlFGrhZkcACcE/g442bA=";
+    hash = "sha256-Pi7Mnv2gdCUevxlaSA0deFidyOfNPvDKPbBRal7KtW0=";
   };
 
-  npmDepsHash = "sha256-5tiG9Daxk2souekAgsVVo8P2wlT+RAVaH0RrP2X8N5s=";
+  npmDepsHash = "sha256-ci9xks8061f/yyxKnGDAzknXFm+po0J4jaNDLdJ0HsM=";
 
   installPhase = ''
     runHook preInstall
