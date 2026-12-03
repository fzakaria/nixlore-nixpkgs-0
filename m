From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxvg: 0.0.9 -> 0.0.10
Date: Thu, 03 Dec 2026 11:46:28 +0000
Message-ID: <597038.patch.ba0f179b3431@nixpkgs.nixlore.dev>
In-Reply-To: <597038@nixpkgs.nixlore.dev>
References: <597038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597038/commits/ba0f179b3431742d00706260262081314cccd909
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxvg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ox/oxvg/package.nix b/pkgs/by-name/ox/oxvg/package.nix
index 499c74e9495a..e69685f385d8 100644
--- a/pkgs/by-name/ox/oxvg/package.nix
+++ b/pkgs/by-name/ox/oxvg/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxvg";
-  version = "0.0.9";
+  version = "0.0.10";
   __structuredAttrs = true;
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-R4Ua+M5/G0Xn+o383WPcbnUOQO2bbL0GEdjIdyk1gLQ=";
+    hash = "sha256-rx0/yyUPcRlazQteY5kmBGba7f21wvcglTMLA+13Uv0=";
   };
 
-  cargoHash = "sha256-RQOWxtXpGfZ25owVQL/IwQx3ndzucXR5IWLIvB8qPfs=";
+  cargoHash = "sha256-aVd37ZxxCcsKaELSS/+iEC434WDecOe3zrB2D0HtfNA=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
