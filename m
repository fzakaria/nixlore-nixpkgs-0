From: "Vikingnope" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vicinae: 0.18.0 -> 0.18.2
Date: Wed, 07 Jan 2026 21:20:45 +0000
Message-ID: <477870.patch.d8053c3e13ed@nixpkgs.nixlore.dev>
In-Reply-To: <477870@nixpkgs.nixlore.dev>
References: <477870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477870/commits/d8053c3e13edf01c82316cabf548d10f4b337e3b
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vicinae/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index df8ccc62d2b3..4f0513f52916 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -22,13 +22,13 @@
 }:
 gcc15Stdenv.mkDerivation (finalAttrs: {
   pname = "vicinae";
-  version = "0.18.0";
+  version = "0.18.2";
 
   src = fetchFromGitHub {
     owner = "vicinaehq";
     repo = "vicinae";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ApMcDKe+6uYb2M+UL8SWW8M1S5bmT8EI5uOChLxzWqs=";
+    hash = "sha256-OPBgcM2ZzbVEUS6lwRpJo2JBfiRK8TmYVSmZImEW2gA=";
   };
 
   apiDeps = fetchNpmDeps {
