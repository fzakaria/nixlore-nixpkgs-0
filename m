From: "Jochen Schalanda" <jochen@schalanda.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-sbx: 0.39.0 -> 0.42.0
Date: Mon, 07 Sep 2026 19:45:58 +0000
Message-ID: <561002.patch.91ce19235ae9@nixpkgs.nixlore.dev>
In-Reply-To: <561002@nixpkgs.nixlore.dev>
References: <561002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561002/commits/91ce19235ae957585e8e454e6b665429fe4c05bf
X-GitHub-Login: joschi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-sbx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
index e08fe53b538a..aa8b1fa222fc 100644
--- a/pkgs/by-name/do/docker-sbx/package.nix
+++ b/pkgs/by-name/do/docker-sbx/package.nix
@@ -17,7 +17,7 @@ let
   hashes = {
     "x86_64-linux" = "sha256-LsRbx5OMIML0Bv6MxyKUrVqVS9wEdgFIS4m/GhCDEdQ=";
     "aarch64-linux" = "sha256-OcRwpfXgmRscI1iVLiqzKnsDCb+lesYra7xktGbQLBc=";
-    "aarch64-darwin" = "sha256-0S+gau7OKY2W2uBYEB8lZTd3CgDvRuZYR2Lg8nsGpaM=";
+    "aarch64-darwin" = "sha256-F4Dhle97s8+q0xdz81kzsxfJA0/UauL+VELxEX6cyEI=";
   };
   platformName = {
     "x86_64-linux" = "linux-amd64";
@@ -27,7 +27,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "docker-sbx";
-  version = "0.39.0";
+  version = "0.42.0";
   src =
     let
       throwPlat = throw "Unsupported platform ${stdenvNoCC.hostPlatform.system}";
