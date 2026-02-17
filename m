From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmsx: move env variables into env for structuredAttrs
Date: Tue, 17 Feb 2026 18:07:48 +0000
Message-ID: <491457.patch.1ae0632a4dc5@nixpkgs.nixlore.dev>
In-Reply-To: <491457@nixpkgs.nixlore.dev>
References: <491457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491457/commits/1ae0632a4dc5377bb6a1d5dcd4bb29089916ce6c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmsx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openmsx/package.nix b/pkgs/by-name/op/openmsx/package.nix
index 89e0ff2e760d..eb1dd576fe45 100644
--- a/pkgs/by-name/op/openmsx/package.nix
+++ b/pkgs/by-name/op/openmsx/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Many thanks @mthuurne from OpenMSX project for providing support to
   # Nixpkgs! :)
-  TCL_CONFIG = "${tcl}/lib/";
+  env.TCL_CONFIG = "${tcl}/lib/";
 
   meta = {
     homepage = "https://openmsx.org";
