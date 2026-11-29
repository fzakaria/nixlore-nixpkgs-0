From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxcd-operator: 0.58.1 -> 0.64.1
Date: Sun, 29 Nov 2026 18:27:25 +0000
Message-ID: <595165.patch.6d05a76e9094@nixpkgs.nixlore.dev>
In-Reply-To: <595165@nixpkgs.nixlore.dev>
References: <595165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595165/commits/6d05a76e909411909dbc5f713bad5551d0075855
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxcd-operator/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fluxcd-operator/package.nix b/pkgs/by-name/fl/fluxcd-operator/package.nix
index 3b1de7601c8e..bbdfb4a8ce9d 100644
--- a/pkgs/by-name/fl/fluxcd-operator/package.nix
+++ b/pkgs/by-name/fl/fluxcd-operator/package.nix
@@ -9,16 +9,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "fluxcd-operator";
-  version = "0.58.1";
+  version = "0.64.1";
 
   src = fetchFromGitHub {
     owner = "controlplaneio-fluxcd";
     repo = "flux-operator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XGjRP9JvEpuVNKcErTKmKi4TGBADpbI1DDXYDd0Bbb4=";
+    hash = "sha256-E2qQFJPRzNw6EcTCmzaph6jWIqh9bNzzE3ZnKgVFJxY=";
   };
 
-  vendorHash = "sha256-9iDxoWnizmTQ4FqxjlGPQO8Au2FxIdcgggtP+3dTOaU=";
+  vendorHash = "sha256-rlGO4Ti8npgkgsfcKI1mpa+EkJwH7ozm0X04Rulv8Ao=";
 
   ldflags = [
     "-s"
