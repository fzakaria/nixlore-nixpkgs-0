From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-utils: 0.33 -> 0.34
Date: Sun, 28 Jun 2026 05:00:30 +0000
Message-ID: <536202.patch.309dcd7dd087@nixpkgs.nixlore.dev>
In-Reply-To: <536202@nixpkgs.nixlore.dev>
References: <536202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536202/commits/309dcd7dd087f2e8b34c37e52e039a45ee647a78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloud-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloud-utils/package.nix b/pkgs/by-name/cl/cloud-utils/package.nix
index 73c98d600722..568fb43df491 100644
--- a/pkgs/by-name/cl/cloud-utils/package.nix
+++ b/pkgs/by-name/cl/cloud-utils/package.nix
@@ -36,12 +36,12 @@ stdenv.mkDerivation (finalAttrs: {
   # $ nix-build nixos/release-combined.nix -A nixos.tests.ec2-nixops
   # growpart is needed in initrd in nixos/system/boot/grow-partition.nix
   pname = "cloud-utils";
-  version = "0.33";
+  version = "0.34";
   src = fetchFromGitHub {
     owner = "canonical";
     repo = "cloud-utils";
     tag = finalAttrs.version;
-    hash = "sha256-YqfkmYclPZu6Mc2bFYxtiuH7uvfa3V4YlD0aHuKn1hw=";
+    hash = "sha256-egnJxXA8huG8IK06Z6v6uA2dbjlChLbEGMtJRhMlFZw=";
   };
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ python3 ];
