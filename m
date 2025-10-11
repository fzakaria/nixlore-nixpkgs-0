From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] entwine: 3.1.1 -> 3.2.0
Date: Sat, 11 Oct 2025 17:38:47 +0000
Message-ID: <451072.patch.52816fb87c5d@nixpkgs.nixlore.dev>
In-Reply-To: <451072@nixpkgs.nixlore.dev>
References: <451072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451072/commits/52816fb87c5d3c454be1b8c66f50713eae2ec2fe
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/entwine/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/entwine/package.nix b/pkgs/by-name/en/entwine/package.nix
index 8714d02efea8..53ca1e0d5391 100644
--- a/pkgs/by-name/en/entwine/package.nix
+++ b/pkgs/by-name/en/entwine/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   gitUpdater,
   cmake,
+  gtest,
+  nlohmann_json,
   pdal,
   curl,
   openssl,
@@ -11,16 +13,18 @@
 
 stdenv.mkDerivation rec {
   pname = "entwine";
-  version = "3.1.1";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "connormanning";
     repo = "entwine";
     rev = version;
-    sha256 = "sha256-1dy5NafKX0E4MwFIggnr7bQIeB1KvqnNaQQUUAs6Bq8=";
+    hash = "sha256-RpUV75Dlyd3wTWGC3btpAFSjqpgK9zLXTl670Oh0Z2o=";
   };
 
   buildInputs = [
+    gtest
+    nlohmann_json
     openssl
     pdal
     curl
