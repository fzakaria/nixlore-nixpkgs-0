From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proton-pass-cli: 2.7.0 -> 2.7.1
Date: Tue, 09 Jun 2026 12:52:51 +0000
Message-ID: <529921.patch.13039096c6de@nixpkgs.nixlore.dev>
In-Reply-To: <529921@nixpkgs.nixlore.dev>
References: <529921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529921/commits/13039096c6de3ffdaf9e951b22ca97878fcc55fd
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protonpass/pass-cli/compare/2.7.0...2.7.1
Changelog: https://github.com/protonpass/pass-cli/blob/main/CHANGELOG.md
---
 pkgs/by-name/pr/proton-pass-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
index 442fef54fe2d..60c5a8704d13 100644
--- a/pkgs/by-name/pr/proton-pass-cli/package.nix
+++ b/pkgs/by-name/pr/proton-pass-cli/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proton-pass-cli";
-  version = "2.7.0";
+  version = "2.7.1";
 
   __structuredAttrs = true;
 
@@ -23,10 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "protonpass";
     repo = "pass-cli";
     tag = finalAttrs.version;
-    hash = "sha256-tiOPGgMXY14k9FsTDcF0uYVEQ8pcK2xijz9HSwiLGNo";
+    hash = "sha256-ZhpWbw6vM3j7s5fcYzJ7lC9vI74lcjTSWycXwvidaS0=";
   };
 
-  cargoHash = "sha256-LLzs6VIn6IxPNluzjXtK61FucxPtmi8vgPn09fNwb9k=";
+  cargoHash = "sha256-kih+CY2l89FTaMy/HPar1FxYfi6WKTg6S+90gHH5wSI=";
 
   # pass-uniffi-bindgen generates the Python bindings via maturin; its source
   # directory is not published in the GitHub repo, so it can't be a member
