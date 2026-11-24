From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libseccomp: 2.6.1 -> 2.6.2
Date: Tue, 24 Nov 2026 02:13:48 +0000
Message-ID: <592384.patch.afd9d7c1f95d@nixpkgs.nixlore.dev>
In-Reply-To: <592384@nixpkgs.nixlore.dev>
References: <592384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592384/commits/afd9d7c1f95de03fae20246a2c53012a84dd2030
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
