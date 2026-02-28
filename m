From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bionic: move env variable into env for structuredAttrs
Date: Sat, 28 Feb 2026 13:22:39 +0000
Message-ID: <495199.patch.30b9cb9c8a41@nixpkgs.nixlore.dev>
In-Reply-To: <495199@nixpkgs.nixlore.dev>
References: <495199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495199/commits/30b9cb9c8a41d251004af08c8193e29b44eff6e3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/bionic-prebuilt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/bionic-prebuilt/default.nix b/pkgs/os-specific/linux/bionic-prebuilt/default.nix
index a647ea98db36..2dd81b9704d0 100644
--- a/pkgs/os-specific/linux/bionic-prebuilt/default.nix
+++ b/pkgs/os-specific/linux/bionic-prebuilt/default.nix
@@ -81,7 +81,7 @@ stdenvNoCC.mkDerivation rec {
     stripRoot = false;
   };
 
-  NIX_DONT_SET_RPATH = true;
+  env.NIX_DONT_SET_RPATH = true;
 
   dontConfigure = true;
   dontBuild = true;
