From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libva: enable structuredAttrs
Date: Thu, 26 Nov 2026 18:30:14 +0000
Message-ID: <593754.patch.22335cc0ddd3@nixpkgs.nixlore.dev>
In-Reply-To: <593754@nixpkgs.nixlore.dev>
References: <593754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593754/commits/22335cc0ddd3d5df2699003bf56bc6267b877781
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libva/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
index 5256ea8f6184..ffeed593b72a 100644
--- a/pkgs/development/libraries/libva/default.nix
+++ b/pkgs/development/libraries/libva/default.nix
@@ -92,6 +92,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Implementation for VA-API (Video Acceleration API)";
     longDescription = ''
