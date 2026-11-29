From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/31] cosmic-monitor: 1.11.0 -> 1.12.0
Date: Sun, 29 Nov 2026 00:09:30 +0000
Message-ID: <594799.patch.b2d2571d234f@nixpkgs.nixlore.dev>
In-Reply-To: <594799@nixpkgs.nixlore.dev>
References: <594799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594799/commits/b2d2571d234fa969a4541ed63b9f046abf0d587f
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pop-os/cosmic-monitor/compare/epoch-1.11.0...epoch-1.12.0
---
 pkgs/by-name/co/cosmic-monitor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-monitor/package.nix b/pkgs/by-name/co/cosmic-monitor/package.nix
index 184fe56fa2b0..e5c8284f42a7 100644
--- a/pkgs/by-name/co/cosmic-monitor/package.nix
+++ b/pkgs/by-name/co/cosmic-monitor/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-monitor";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-monitor";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-wvNlf7cTp//W5RwHV677rbheN68z9TLKWltllCAcdpQ=";
+    hash = "sha256-poz+MQdeVYkzzz1I94Bku/EgdtGiqKswA2cU928tzoE=";
   };
 
-  cargoHash = "sha256-KfnDRBMCbDn5WwAFufUE2eNi5vsb+2xlsXt5uiCnzuY=";
+  cargoHash = "sha256-xgywjLnH025PJaIhTiDkaRQCr3YzNVbG1WGmlzbd924=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
