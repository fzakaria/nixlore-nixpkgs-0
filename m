From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pelican-panel: 1.0.0-rc.4 -> 1.0.0-rc.5
Date: Mon, 07 Dec 2026 15:04:35 +0000
Message-ID: <598794.patch.df29c9ace0f9@nixpkgs.nixlore.dev>
In-Reply-To: <598794@nixpkgs.nixlore.dev>
References: <598794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598794/commits/df29c9ace0f9b57487614061bb5448ab662adc7d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d31ef16087d98c57bd92d13acf4d053916f05329)
---
 pkgs/by-name/pe/pelican-panel/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
index e23c43a97815..f9935c3ec203 100644
--- a/pkgs/by-name/pe/pelican-panel/package.nix
+++ b/pkgs/by-name/pe/pelican-panel/package.nix
@@ -16,13 +16,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   name = "${finalAttrs.pname}-${finalAttrs.version}";
 
   pname = "pelican-panel";
-  version = "1.0.0-rc.4";
+  version = "1.0.0-rc.5";
 
   src = fetchFromGitHub {
     owner = "pelican";
     repo = "panel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ic3ldf0W2FLGFA9v2Oq+1NVj/m7tcnnZyhoo0MYCq7U=";
+    hash = "sha256-dcKw8pEfLNj0twWbmTykag7GNAJuTmLehaXpgwvJcaQ=";
   };
 
   buildInputs = [ php85 ];
@@ -45,14 +45,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     strictDeps = true;
   };
 
-  vendorHash = "sha256-dljZJ800563NHufyXrJfD/TLGRtyVrc0LYQp1Cr7eRY=";
+  vendorHash = "sha256-tGdFsF4ONYpQH8AfVrBfBPMMzS8n6Cdm12iw9Iy9U+M=";
 
   # Disable plugin page until support is added in NixOS module
   patches = lib.optional (!enablePlugins) ./disable-plugin-page.patch;
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-SJInvbGjDg3Ook8HDTBoiJqfRN1rN2pi9YBSGgDfv58=";
+    hash = "sha256-y5f9zHFAtM+b//FN/soQN0adrBmDeIldK2ueub4zDf8=";
   };
 
   installPhase = ''
