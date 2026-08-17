From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.corefreq: 2.1.2 -> 2.1.7
Date: Mon, 17 Aug 2026 06:36:04 +0000
Message-ID: <553538.patch.59bdb472e9d0@nixpkgs.nixlore.dev>
In-Reply-To: <553538@nixpkgs.nixlore.dev>
References: <553538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553538/commits/59bdb472e9d039f1f1fcde12507a10a8de019ca2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/corefreq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/corefreq/default.nix b/pkgs/os-specific/linux/corefreq/default.nix
index d6e0ca01d286..ffa7344b3b41 100644
--- a/pkgs/os-specific/linux/corefreq/default.nix
+++ b/pkgs/os-specific/linux/corefreq/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "corefreq";
-  version = "2.1.2";
+  version = "2.1.7";
 
   src = fetchFromGitHub {
     owner = "cyring";
     repo = "CoreFreq";
     tag = finalAttrs.version;
-    hash = "sha256-nCkQ03/h3uP0KcX1sTaOdaB1Eh9tBZgLnJu8AoRAa04=";
+    hash = "sha256-jZDpK90uUBCp/toi3Ni/yJY1oH3ObaJIUYjr0HD5aME=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
