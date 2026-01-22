From: "Jake Waksbaum" <jake@waksbaum.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tangara-cli: 0.4.3 -> 0.5.2
Date: Thu, 22 Jan 2026 18:04:52 +0000
Message-ID: <482763.patch.eedfe72ee29f@nixpkgs.nixlore.dev>
In-Reply-To: <482763@nixpkgs.nixlore.dev>
References: <482763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482763/commits/eedfe72ee29fe6f1bc645a99e6fc0b39094d6a39
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tangara-cli/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tangara-cli/package.nix b/pkgs/by-name/ta/tangara-cli/package.nix
index 16f1ae629d35..a31da708d33a 100644
--- a/pkgs/by-name/ta/tangara-cli/package.nix
+++ b/pkgs/by-name/ta/tangara-cli/package.nix
@@ -5,26 +5,28 @@
 
   pkg-config,
   udev,
+  openssl,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tangara-cli";
-  version = "0.4.3";
+  version = "0.5.2";
 
   src = fetchFromGitHub {
     owner = "haileys";
     repo = "tangara-companion";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pTE+xlXWIOOt1oiKosnbXTCLYoAqP3CfXA283a//Ds0=";
+    hash = "sha256-x/xB+itr1GVcaTEre3u6Lchg9VcSzWiNyWVGv5Aczgw=";
   };
 
-  cargoHash = "sha256-C7Q3Oo/aBBH6pW1zSFQ2nD07+wu8uXfRSwNif2pVlW0=";
+  cargoHash = "sha256-PVTfAG2AOioW1zVXtXB5SBJX2sJoWVRQO3NafUOAleo=";
 
   nativeBuildInputs = [
     pkg-config
   ];
 
   buildInputs = [
+    openssl
     udev
   ];
 
