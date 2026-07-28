From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seamonkey: 2.53.23 -> 2.53.24
Date: Tue, 28 Jul 2026 12:34:56 +0000
Message-ID: <546655.patch.5cbf2fbcef13@nixpkgs.nixlore.dev>
In-Reply-To: <546655@nixpkgs.nixlore.dev>
References: <546655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546655/commits/5cbf2fbcef13939c3625acff1f5041f85d33e4b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seamonkey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seamonkey/package.nix b/pkgs/by-name/se/seamonkey/package.nix
index 32a47be98fac..0539cf5c05f6 100644
--- a/pkgs/by-name/se/seamonkey/package.nix
+++ b/pkgs/by-name/se/seamonkey/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation rec {
   pname = "seamonkey";
-  version = "2.53.23";
+  version = "2.53.24";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   # Upstream requires highly deprecated build tools to compile from source
   src = fetchurl {
     url = "https://archive.seamonkey-project.org/releases/${version}/linux-x86_64/en-US/seamonkey-${version}.en-US.linux-x86_64.tar.bz2";
-    sha256 = "1si5vqprq7hgm366db76yziqxcqdvxj675kgxb6lp2ppprl8rlkw";
+    sha256 = "sha256-Y/vh0PXKNbsijkfrWGqBxXh96/vCeiQhKeqeEzQp2Cw=";
   };
 
   nativeBuildInputs = [
