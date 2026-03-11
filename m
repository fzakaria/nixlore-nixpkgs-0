From: "hotburger" <33610620+hotburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] amdenc: 1.0-1787253 -> 25.10-2203192
Date: Wed, 11 Mar 2026 23:56:59 +0000
Message-ID: <499087.patch.eaa12161a0d6@nixpkgs.nixlore.dev>
In-Reply-To: <499087@nixpkgs.nixlore.dev>
References: <499087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499087/commits/eaa12161a0d6791a8a95bf98333486a969d1c664
X-GitHub-Login: alliumm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amdenc/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/am/amdenc/package.nix b/pkgs/by-name/am/amdenc/package.nix
index 3953ac7beb69..02135b99eb95 100644
--- a/pkgs/by-name/am/amdenc/package.nix
+++ b/pkgs/by-name/am/amdenc/package.nix
@@ -7,16 +7,16 @@
 }:
 
 let
-  amdgpuVersion = "6.1.3";
-  ubuntuVersion = "22.04";
+  amdgpuVersion = "6.4.4";
+  ubuntuVersion = "24.04";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "amdenc";
-  version = "1.0-1787253";
+  version = "25.10-2203192";
 
   src = fetchurl {
     url = "https://repo.radeon.com/amdgpu/${amdgpuVersion}/ubuntu/pool/proprietary/liba/libamdenc-amdgpu-pro/libamdenc-amdgpu-pro_${finalAttrs.version}.${ubuntuVersion}_amd64.deb";
-    hash = "sha256-RSkWQ3g++uKVrk5J9R8WA6qL0f+B2z8/mlflQ/cQZcg=";
+    hash = "sha256-jEvHZxTzN8TzZJuouYaOGw9xaRINA/zEg+56s/13ruw=";
   };
 
   nativeBuildInputs = [
