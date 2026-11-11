From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smb1r: 1.1-stable -> 1.1-26w28a
Date: Wed, 11 Nov 2026 12:48:20 +0000
Message-ID: <586697.patch.51f9b360b06c@nixpkgs.nixlore.dev>
In-Reply-To: <586697@nixpkgs.nixlore.dev>
References: <586697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586697/commits/51f9b360b06ca8e09f21f299a1d8d3e158699038
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smb1r/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smb1r/package.nix b/pkgs/by-name/sm/smb1r/package.nix
index e8c82c2669ee..d2e034da58a5 100644
--- a/pkgs/by-name/sm/smb1r/package.nix
+++ b/pkgs/by-name/sm/smb1r/package.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "smb1r";
-  version = "1.1-stable";
+  version = "1.1-26w28a";
 
   src = fetchFromGitHub {
     owner = "JHDev2006";
     repo = "Super-Mario-Bros.-Remastered-Public";
     tag = finalAttrs.version;
-    hash = "sha256-2js1i2hQRw9ZNkj7587EZzVOt3ylOVW3WOpIEA/72Fk=";
+    hash = "sha256-QxKm65kAs+zo/rjQHg7t8/Y1Pp0sUTkyB+p2nTGN5kw=";
   };
 
   __structuredAttrs = true;
