From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libxaw3d: enable structuredAttrs
Date: Thu, 26 Nov 2026 20:25:46 +0000
Message-ID: <593821.patch.df471bf1e6ec@nixpkgs.nixlore.dev>
In-Reply-To: <593821@nixpkgs.nixlore.dev>
References: <593821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593821/commits/df471bf1e6ec63662ed632c82db61fce905b48e0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxaw3d/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxaw3d/package.nix b/pkgs/by-name/li/libxaw3d/package.nix
index 1092afbd0f0d..702bac13ab98 100644
--- a/pkgs/by-name/li/libxaw3d/package.nix
+++ b/pkgs/by-name/li/libxaw3d/package.nix
@@ -54,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { extraArgs = [ "--version-regex=libXaw3d-(.*)" ]; };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "3D appearance variant of the X Athena Widget Set";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxaw3d";
