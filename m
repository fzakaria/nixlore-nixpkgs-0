From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.amneziawg: 3.1.20260828 -> 3.1.20260906
Date: Wed, 16 Sep 2026 18:05:41 +0000
Message-ID: <563984.patch.dbc9d1adc3f9@nixpkgs.nixlore.dev>
In-Reply-To: <563984@nixpkgs.nixlore.dev>
References: <563984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563984/commits/dbc9d1adc3f9dc16970df19994bbd15dc1d83156
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/amneziawg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/amneziawg/default.nix b/pkgs/os-specific/linux/amneziawg/default.nix
index fb7c55b4ac31..eecc39192561 100644
--- a/pkgs/os-specific/linux/amneziawg/default.nix
+++ b/pkgs/os-specific/linux/amneziawg/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amneziawg";
-  version = "3.1.20260828";
+  version = "3.1.20260906";
 
   src = fetchFromGitHub {
     owner = "amnezia-vpn";
     repo = "amneziawg-linux-kernel-module";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eYZDt8TEdWywnK6Ue6y9PfRavwOH1kTLKYY/mD8AcQI=";
+    hash = "sha256-AFcbDRM+rzR6Pz0MMUMWaphhKwVQ1A1uUnjy03kXbxk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
