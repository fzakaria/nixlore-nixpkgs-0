From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] libseccomp: 2.6.1 -> 2.6.2
Date: Fri, 04 Dec 2026 11:45:10 +0000
Message-ID: <597473.patch.46759303953f@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/46759303953ffc7f6b15def8aa4e1f275f919297
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114510.iiD3i0-Qr6fSFQy0Yr-tgX22AX8N6KMHPOsyABEjWoI@z>

Changes: https://github.com/seccomp/libseccomp/releases/tag/v2.6.2
(cherry picked from commit dcd080a3099067719d801d589a2594057371a880)
---
 pkgs/by-name/li/libseccomp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libseccomp/package.nix b/pkgs/by-name/li/libseccomp/package.nix
index 64677eb94051..79b8b8eecbb3 100644
--- a/pkgs/by-name/li/libseccomp/package.nix
+++ b/pkgs/by-name/li/libseccomp/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libseccomp";
-  version = "2.6.1";
+  version = "2.6.2";
 
   src = fetchurl {
     url = "https://github.com/seccomp/libseccomp/releases/download/v${finalAttrs.version}/libseccomp-${finalAttrs.version}.tar.gz";
-    hash = "sha256-UB9mxmciXVN5G5fh18+Fq3ZMKX0EiB9g849FHEsO4b4=";
+    hash = "sha256-a4RdNSxteIfY0TTEPYaFDUD13O4RrRZ1wYGXrk2GnUI=";
   };
 
   outputs = [
