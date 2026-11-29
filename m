From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkit-stdin-agent: 0.3.4 -> 0.3.5
Date: Sun, 29 Nov 2026 09:17:42 +0000
Message-ID: <594955.patch.2d14db92c5e1@nixpkgs.nixlore.dev>
In-Reply-To: <594955@nixpkgs.nixlore.dev>
References: <594955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594955/commits/2d14db92c5e1e6d8a2da1d5f5dc40ced7296073a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 12c9e517afaf75466e8b89efbb5f0230c645128a)
---
 pkgs/by-name/po/polkit-stdin-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/polkit-stdin-agent/package.nix b/pkgs/by-name/po/polkit-stdin-agent/package.nix
index 4aefb608d8c6..c9714533be3e 100644
--- a/pkgs/by-name/po/polkit-stdin-agent/package.nix
+++ b/pkgs/by-name/po/polkit-stdin-agent/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "polkit-stdin-agent";
-  version = "0.3.4";
+  version = "0.3.5";
 
   src = fetchFromCodeberg {
     owner = "r-vdp";
     repo = "polkit-stdin-agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aZIKtIt/Z63o+81pW31iRmbVULx2ULz46UFfMaBQGVc=";
+    hash = "sha256-ZiLnY9JxfPBFKUj1ELaS0GWuv5dxdE5uJvZWNBrPRRw=";
   };
 
-  cargoHash = "sha256-Vbs5GwT9oPf0tm8PfyOs8TpEfeStxElWh7ftmvgodCo=";
+  cargoHash = "sha256-DwGxT+HxPvhCCt1efrIjVDIG3Ai52QcPQwiJ/4dkX2g=";
 
   __structuredAttrs = true;
 
