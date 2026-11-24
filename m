From: "Eduwardo Horibe" <eduhoribe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] losslesscut: 3.70.2-unstable-2026-10-24 -> 3.70.2
Date: Tue, 24 Nov 2026 12:57:30 +0000
Message-ID: <592557.patch.e98aa13533a9@nixpkgs.nixlore.dev>
In-Reply-To: <592557@nixpkgs.nixlore.dev>
References: <592557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592557/commits/e98aa13533a9b24264779230b32da9c095b550b4
X-GitHub-Login: eduhoribe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losslesscut/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
index 89284c0148c9..e3a8cddc3c42 100644
--- a/pkgs/by-name/lo/losslesscut/package.nix
+++ b/pkgs/by-name/lo/losslesscut/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "losslesscut";
-  version = "3.70.2-unstable-2026-10-24";
+  version = "3.70.2";
 
   src = fetchFromGitHub {
     owner = "mifi";
     repo = "lossless-cut";
-    rev = "14b89b425213b447396e3c3cddc2ef2a7d45d61f";
-    hash = "sha256-9iYZT3/cQyU7uVHvXdHoM/jNzubZMX4XYkKhAePl6uo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dG1jLOsAcRZHNcpWyrdYQEvK9fNEUG+YNZVwUKL0UUQ=";
   };
 
   patches = [
@@ -177,7 +177,7 @@ stdenv.mkDerivation (finalAttrs: {
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-xsw9AqsOTCGHDNPqt+dspXw7dvBhaKcQY35XZQ0Cmag=";
+    hash = "sha256-RPdiO/q99BN+gCPttBKb5/KBfGP1kRz/egMisR6WcEU=";
   };
 
   postConfigure = ''
