From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-attn-4: 4.0.0.beta40 -> 4.0.0.beta41
Date: Sat, 28 Nov 2026 23:54:21 +0000
Message-ID: <594795.patch.737a4cc3b3f2@nixpkgs.nixlore.dev>
In-Reply-To: <594795@nixpkgs.nixlore.dev>
References: <594795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594795/commits/737a4cc3b3f23cb516a4e93975cf5fd8d54255fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flash-attn-4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flash-attn-4/default.nix b/pkgs/development/python-modules/flash-attn-4/default.nix
index e36b0426098a..5cb43471f675 100644
--- a/pkgs/development/python-modules/flash-attn-4/default.nix
+++ b/pkgs/development/python-modules/flash-attn-4/default.nix
@@ -21,14 +21,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "flash-attn-4";
-  version = "4.0.0.beta40";
+  version = "4.0.0.beta41";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Dao-AILab";
     repo = "flash-attention";
     tag = "fa4-v${finalAttrs.version}";
-    hash = "sha256-wfsUsST9rnyg14o+x5foxAFIgb2n85rzBvBnlK9fMMo=";
+    hash = "sha256-dxXHSLoBYY9OgdY6F8e7FsWdajj9mIygZ5rs0/8fdFA=";
   };
 
   # FA4 is a separate distribution shipped under flash_attn/cute/ with its own pyproject.toml.
