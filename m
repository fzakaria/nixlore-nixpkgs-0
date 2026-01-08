From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vinegar: 1.9.2 -> 1.9.3
Date: Thu, 08 Jan 2026 15:19:20 +0000
Message-ID: <478101.patch.2826676309a0@nixpkgs.nixlore.dev>
In-Reply-To: <478101@nixpkgs.nixlore.dev>
References: <478101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478101/commits/2826676309a0411e4b7f1591cd16a9d3cc6e554b
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vinegarhq/vinegar/compare/v1.9.2...v1.9.3

Changelog: https://github.com/vinegarhq/vinegar/releases/tag/v1.9.3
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
