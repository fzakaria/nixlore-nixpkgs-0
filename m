From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/47] imake: remove redundant inherit
Date: Mon, 15 Dec 2025 09:51:57 +0000
Message-ID: <470977.patch.cb3c79a53f6a@nixpkgs.nixlore.dev>
In-Reply-To: <470977@nixpkgs.nixlore.dev>
References: <470977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470977/commits/cb3c79a53f6a0de464f753ae21f9e8389bd91f10
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imake/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/im/imake/package.nix b/pkgs/by-name/im/imake/package.nix
index ded538891614..bc69d73b09f7 100644
--- a/pkgs/by-name/im/imake/package.nix
+++ b/pkgs/by-name/im/imake/package.nix
@@ -72,7 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${xorg-cf-files}/lib/X11/config/* $out/lib/X11/config
   '';
 
-  inherit xorg-cf-files;
   setupHook = ./setup-hook.sh;
 
   passthru = {
