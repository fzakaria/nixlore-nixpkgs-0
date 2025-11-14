From: "ljxfstorm" <ljxf.storm@live.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gemini-cli-bin: 0.13.0 -> 0.15.0
Date: Fri, 14 Nov 2025 01:11:32 +0000
Message-ID: <461424.patch.f3d3c783c43a@nixpkgs.nixlore.dev>
In-Reply-To: <461424@nixpkgs.nixlore.dev>
References: <461424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461424/commits/f3d3c783c43acf1e14d729528954b3d339f221d7
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/google-gemini/gemini-cli/releases/tag/v0.15.0
---
 pkgs/by-name/ge/gemini-cli-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
index 706267d04148..6e312e3ee1ca 100644
--- a/pkgs/by-name/ge/gemini-cli-bin/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-bin/package.nix
@@ -8,11 +8,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gemini-cli-bin";
-  version = "0.13.0";
+  version = "0.15.0";
 
   src = fetchurl {
     url = "https://github.com/google-gemini/gemini-cli/releases/download/v${finalAttrs.version}/gemini.js";
-    hash = "sha256-P3haGRJrdELTPxKuaMrn/AmOAPH08R9nqNw2pwmEd+0=";
+    hash = "sha256-gtbG+KuVKiSwHPP4Mcpe2uK1twJGsyIzpdqoiJiPVzc=";
   };
 
   dontUnpack = true;
