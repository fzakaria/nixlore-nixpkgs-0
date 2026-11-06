From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-pass-cli: 2.5.1 -> 2.7.0
Date: Fri, 06 Nov 2026 08:11:22 +0000
Message-ID: <583910.patch.d58934ebf9bb@nixpkgs.nixlore.dev>
In-Reply-To: <583910@nixpkgs.nixlore.dev>
References: <583910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583910/commits/d58934ebf9bb718bab469a2908b690bee2a29089
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protonpass/pass-cli/compare/2.5.1...2.7.0
Changelog: https://github.com/protonpass/pass-cli/blob/main/CHANGELOG.md
---
 pkgs/by-name/pr/proton-pass-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
index 9d05a96a8afa..53e29412f5c8 100644
--- a/pkgs/by-name/pr/proton-pass-cli/package.nix
+++ b/pkgs/by-name/pr/proton-pass-cli/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "proton-pass-cli";
-  version = "2.5.1";
+  version = "2.7.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -57,15 +57,15 @@ stdenv.mkDerivation (finalAttrs: {
     sources = {
       "aarch64-darwin" = fetchurl {
         url = "https://proton.me/download/pass-cli/${finalAttrs.version}/pass-cli-macos-aarch64";
-        hash = "sha256-LFg03SG+80HbcMOeqgo1PUueSaig1OVXnAL2LtcNs9k=";
+        hash = "sha256-8XIiYZtMTEES7Mw3lu3qS8Dko0HciWD3u0AjeCrcxKE=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://proton.me/download/pass-cli/${finalAttrs.version}/pass-cli-linux-aarch64";
-        hash = "sha256-AwQsitcLIfodqDTy5OdEhHEKs/BXVK8QxQNazfaPPIc=";
+        hash = "sha256-k5GNViFZPKyIlWhU0PUsvEOFHc2cAYQP/kioizvoTGs=";
       };
       "x86_64-linux" = fetchurl {
         url = "https://proton.me/download/pass-cli/${finalAttrs.version}/pass-cli-linux-x86_64";
-        hash = "sha256-QOJ2ReBIX18NuSi4FGnRxafIlooWKVbpQAaUdiRMArE=";
+        hash = "sha256-/ZM+dheaWjOylYU+nGaW5J5YT+IUGxqvxjo9eMB5HNs=";
       };
     };
     updateScript = writeShellScript "update-proton-pass-cli" ''
