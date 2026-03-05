From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] calendr: 1.22.2 -> 1.26.0
Date: Thu, 05 Mar 2026 20:40:25 +0000
Message-ID: <496982.patch.876394c43f93@nixpkgs.nixlore.dev>
In-Reply-To: <496982@nixpkgs.nixlore.dev>
References: <496982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496982/commits/876394c43f934889e27c2cb7639a0278a7873182
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/ca/calendr/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calendr/package.nix b/pkgs/by-name/ca/calendr/package.nix
index 13c074e2446b..8d8716ffdd5e 100644
--- a/pkgs/by-name/ca/calendr/package.nix
+++ b/pkgs/by-name/ca/calendr/package.nix
@@ -7,11 +7,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "calendr";
-  version = "1.20.3";
+  version = "1.26.0";
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/pakerwreah/Calendr/releases/download/v${finalAttrs.version}/Calendr.zip";
-    hash = "sha256-l3ZEYRW4/17+DxrFbKLPGkZ+ce3Ss06yZBYb4VDGd+Y=";
+    hash = "sha256-ZCwJVv0PFpgS3zrO0Ny8ireoYfCgF9ohCUAIE/3tDV4=";
   };
 
   nativeBuildInputs = [ unzip ];
