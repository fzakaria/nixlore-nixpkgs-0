From: "hotburger" <33610620+hotburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amf: 1.4.34-1787253 -> 1.4.37-2203192
Date: Wed, 11 Mar 2026 23:57:00 +0000
Message-ID: <499087.patch.de04d8259eb6@nixpkgs.nixlore.dev>
In-Reply-To: <499087@nixpkgs.nixlore.dev>
References: <499087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499087/commits/de04d8259eb6bb7a191b27727391a6f377d3cc80
X-GitHub-Login: alliumm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amf/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/am/amf/package.nix b/pkgs/by-name/am/amf/package.nix
index 13564a3e7a08..c179de80dbe1 100644
--- a/pkgs/by-name/am/amf/package.nix
+++ b/pkgs/by-name/am/amf/package.nix
@@ -9,16 +9,16 @@
 }:
 
 let
-  amdgpuVersion = "6.1.3";
-  ubuntuVersion = "22.04";
+  amdgpuVersion = "6.4.4";
+  ubuntuVersion = "24.04";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "amf";
-  version = "1.4.34-1787253";
+  version = "1.4.37-2203192";
 
   src = fetchurl {
     url = "https://repo.radeon.com/amdgpu/${amdgpuVersion}/ubuntu/pool/proprietary/a/amf-amdgpu-pro/amf-amdgpu-pro_${finalAttrs.version}.${ubuntuVersion}_amd64.deb";
-    hash = "sha256-5sMI0ktqQDTu5xOKP9T9vjaSIHQizF1wHhqJcVnY40c=";
+    hash = "sha256-pklpKaWLrcClRRaY9jJhFZLbyFXPUY9H5UpmARrgFPU=";
   };
 
   nativeBuildInputs = [
