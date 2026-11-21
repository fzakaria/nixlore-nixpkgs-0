From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doxygen: enable structuredAttrs
Date: Sat, 21 Nov 2026 13:11:56 +0000
Message-ID: <591297.patch.672c2f192775@nixpkgs.nixlore.dev>
In-Reply-To: <591297@nixpkgs.nixlore.dev>
References: <591297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591297/commits/672c2f192775ebb6dd0b4ce62a86471a04a8d226
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doxygen/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/do/doxygen/package.nix b/pkgs/by-name/do/doxygen/package.nix
index 7aa13f9ca6d4..e89e9ab75f48 100644
--- a/pkgs/by-name/do/doxygen/package.nix
+++ b/pkgs/by-name/do/doxygen/package.nix
@@ -79,6 +79,8 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r ../examples $examples
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     license = lib.licenses.gpl2Plus;
     homepage = "https://www.doxygen.nl";
