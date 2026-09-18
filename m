From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.mps: 2026.1 -> 2026.1.1
Date: Fri, 18 Sep 2026 11:13:30 +0000
Message-ID: <564557.patch.1a5ceb94ea7a@nixpkgs.nixlore.dev>
In-Reply-To: <564557@nixpkgs.nixlore.dev>
References: <564557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564557/commits/1a5ceb94ea7a5571fe9ea0148a656b60c9f49978
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/ides/mps.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/mps.nix b/pkgs/applications/editors/jetbrains/ides/mps.nix
index c1227dcfcc55..b457e009986d 100644
--- a/pkgs/applications/editors/jetbrains/ides/mps.nix
+++ b/pkgs/applications/editors/jetbrains/ides/mps.nix
@@ -13,16 +13,16 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/mps/2026.1/MPS-2026.1.tar.gz";
-      hash = "sha256-NbURKu1jTPoJQvV8FpMacBa+FehF7XfF6xZmIhFlb2A=";
+      url = "https://download.jetbrains.com/mps/2026.1/MPS-2026.1.1.tar.gz";
+      hash = "sha256-TgxyHpIthZtUA0enOQO9y1sBdYGyXe7I1nN+BlsGfrY=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/mps/2026.1/MPS-2026.1.tar.gz";
-      hash = "sha256-NbURKu1jTPoJQvV8FpMacBa+FehF7XfF6xZmIhFlb2A=";
+      url = "https://download.jetbrains.com/mps/2026.1/MPS-2026.1.1.tar.gz";
+      hash = "sha256-TgxyHpIthZtUA0enOQO9y1sBdYGyXe7I1nN+BlsGfrY=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/mps/2026.1/MPS-2026.1-macos-aarch64.dmg";
-      hash = "sha256-5VtPS26/vCKa+mfDAQKgd9x5A+Cqv39Kz+2EKkgul+I=";
+      url = "https://download.jetbrains.com/mps/2026.1/MPS-2026.1.1-macos-aarch64.dmg";
+      hash = "sha256-uRcNzgtH9VUTztn4FhQGQEPq0KXu9SqvlIfPBPvXjJs=";
     };
   };
   # update-script-end: urls
@@ -36,8 +36,8 @@ jetbrains.mkJetBrainsProduct {
   product = "MPS";
 
   # update-script-start: version
-  version = "2026.1";
-  buildNumber = "261.25134.779";
+  version = "2026.1.1";
+  buildNumber = "261.25134.877";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
