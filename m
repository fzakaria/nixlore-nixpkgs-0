From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imagineer: 0.24.0 -> 0.25.1
Date: Tue, 24 Nov 2026 13:24:03 +0000
Message-ID: <592569.patch.937133e84792@nixpkgs.nixlore.dev>
In-Reply-To: <592569@nixpkgs.nixlore.dev>
References: <592569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592569/commits/937133e8479293aa42b90d93b40f1a6ef010bcca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5c2e448353f3d440c0a6e5c174a6f128713c4f3a)
---
 pkgs/by-name/im/imagineer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/imagineer/package.nix b/pkgs/by-name/im/imagineer/package.nix
index 24e108b02ff0..10c2134ecd0a 100644
--- a/pkgs/by-name/im/imagineer/package.nix
+++ b/pkgs/by-name/im/imagineer/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "imagineer";
-  version = "0.24.0";
+  version = "0.25.1";
 
   src = fetchFromGitHub {
     owner = "foresterre";
     repo = "imagineer";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-pnnMRRccxSA5F6oIbe9wvdMmuSUMI7Da+NtwyH2psjo=";
+    hash = "sha256-Joqw/PECC5h1WoAEce8R6DlgLAhh2suqphDxJfwVz0o=";
   };
 
-  cargoHash = "sha256-6QMMP6Uss9r6zNd/S6w7yo19IBOQyLmFvcn2o0MkOq4=";
+  cargoHash = "sha256-S5T+V9d9TVuOK2K/4DSUK2/ufenko+8Gw37wG4HeYS4=";
 
   nativeBuildInputs = [
     installShellFiles
