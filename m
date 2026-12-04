From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meles: 0.4.1 -> 0.5.0
Date: Fri, 04 Dec 2026 16:18:51 +0000
Message-ID: <597551.patch.7409ff1f869e@nixpkgs.nixlore.dev>
In-Reply-To: <597551@nixpkgs.nixlore.dev>
References: <597551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597551/commits/7409ff1f869e550ee9fbbef1c5025c72749d8082
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/movray/meles/compare/v0.4.1...v0.5.0

Changelog: https://github.com/movray/meles/blob/refs/tags/v0.5.0/CHANGELOG.md
---
 pkgs/by-name/me/meles/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/meles/package.nix b/pkgs/by-name/me/meles/package.nix
index c44ca39d9a86..95edc43a62e5 100644
--- a/pkgs/by-name/me/meles/package.nix
+++ b/pkgs/by-name/me/meles/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "meles";
-  version = "0.4.1";
+  version = "0.5.0";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "movray";
     repo = "meles";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DIHK+JtzAZTJyTg5OrHVgd48qv9Z95DvK2p8jBQHvUg=";
+    hash = "sha256-9Ubz2SRixa3UxWkKFFJcKF2HIkAsx4b0ScTPAsma14A=";
   };
 
-  vendorHash = "sha256-4YtBSkpZq5gTbaiV1te7WVyHWLRibK7e4YZAoNlHUaY=";
+  vendorHash = "sha256-zeSD+QxtNT2/3HmwCr1eFEo9kRNOHPK7ZN2G/oi/pDo=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
