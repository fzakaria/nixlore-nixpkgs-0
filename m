From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vinegar: 1.9.2 -> 1.9.3
Date: Mon, 12 Jan 2026 16:35:00 +0000
Message-ID: <479417.patch.9900f8e8190e@nixpkgs.nixlore.dev>
In-Reply-To: <479417@nixpkgs.nixlore.dev>
References: <479417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479417/commits/9900f8e8190ee5656eca0b816f7a48cc99c3b7a0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vinegarhq/vinegar/compare/v1.9.2...v1.9.3

Changelog: https://github.com/vinegarhq/vinegar/releases/tag/v1.9.3
(cherry picked from commit 2826676309a0411e4b7f1591cd16a9d3cc6e554b)
---
 pkgs/by-name/vi/vinegar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
index dd929610b2a4..dcf83259e794 100644
--- a/pkgs/by-name/vi/vinegar/package.nix
+++ b/pkgs/by-name/vi/vinegar/package.nix
@@ -126,13 +126,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "vinegar";
-  version = "1.9.2";
+  version = "1.9.3";
 
   src = fetchFromGitHub {
     owner = "vinegarhq";
     repo = "vinegar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wL7tdGza+lrIwpG5yG3lIrFq7XoKVR+IIWZIij3eQ5k=";
+    hash = "sha256-0MNUkfhbsvOJdN89VGTuf3zHUFhimiCNuoY47V03Cgo=";
   };
 
   vendorHash = "sha256-gzy7Lw7AP1evPSDSzMQb/yzn+8uVtyk8TOBL2fjE3R8=";
