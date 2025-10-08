From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] airspyhf: 1.6.8 -> unstable-2025-07-12
Date: Wed, 08 Oct 2025 11:05:12 +0000
Message-ID: <449871.patch.1d5af048f188@nixpkgs.nixlore.dev>
In-Reply-To: <449871@nixpkgs.nixlore.dev>
References: <449871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449871/commits/1d5af048f1888acc0f3436671c996dd10b2eefd8
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airspyhf/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ai/airspyhf/package.nix b/pkgs/by-name/ai/airspyhf/package.nix
index 972a80ebe038..4d7759e1e0af 100644
--- a/pkgs/by-name/ai/airspyhf/package.nix
+++ b/pkgs/by-name/ai/airspyhf/package.nix
@@ -7,15 +7,15 @@
   libusb1,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "airspyhf";
-  version = "1.6.8";
+  version = "1.6.8-unstable-2025-07-12";
 
   src = fetchFromGitHub {
     owner = "airspy";
     repo = "airspyhf";
-    tag = version;
-    hash = "sha256-RKTMEDPeKcerJZtXTn8eAShxDcZUMgeQg/+7pEpMyVg=";
+    rev = "87cf12a30f3a0f10f313aab8e54999ca69b753af";
+    hash = "sha256-7bXBv4YTOaWRFI6Svb9/lSBEAssUgJMqxKM5zHk1swM=";
   };
 
   nativeBuildInputs = [
