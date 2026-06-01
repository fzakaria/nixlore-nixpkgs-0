From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] infamousplugins: drop pcre
Date: Mon, 01 Jun 2026 22:03:03 +0000
Message-ID: <526900.patch.0808a09b0ca4@nixpkgs.nixlore.dev>
In-Reply-To: <526900@nixpkgs.nixlore.dev>
References: <526900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526900/commits/0808a09b0ca4a1394875a5e928d7f8435fac4e76
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/infamousplugins/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/in/infamousplugins/package.nix b/pkgs/by-name/in/infamousplugins/package.nix
index 89bad210bd0f..37b786e422b8 100644
--- a/pkgs/by-name/in/infamousplugins/package.nix
+++ b/pkgs/by-name/in/infamousplugins/package.nix
@@ -10,7 +10,6 @@
   libxdmcp,
   libxft,
   ntk,
-  pcre,
   fftwFloat,
   zita-resampler,
 }:
@@ -37,7 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxft
     ntk
-    pcre
     fftwFloat
     zita-resampler
   ];
