From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mumps: 5.9.1 -> 5.9.2
Date: Sat, 14 Nov 2026 04:42:36 +0000
Message-ID: <587964.patch.743e01fff602@nixpkgs.nixlore.dev>
In-Reply-To: <587964@nixpkgs.nixlore.dev>
References: <587964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587964/commits/743e01fff6027f18d3e8fd75ec6ce126c268a378
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mumps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
index f3f7897afb13..82078dc4056c 100644
--- a/pkgs/by-name/mu/mumps/package.nix
+++ b/pkgs/by-name/mu/mumps/package.nix
@@ -49,7 +49,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mumps";
-  version = "5.9.1";
+  version = "5.9.2";
   # makeFlags contain space and one should use makeFlagsArray+
   # Setting this magic var is an optional solution
   __structuredAttrs = true;
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchzip {
     url = "https://mumps-solver.org/MUMPS_${finalAttrs.version}.tar.gz";
-    hash = "sha256-DHuOlExYaksyW9UU23ddz8Jbit7nIkMRaHsBmBE+Py8=";
+    hash = "sha256-I8aq0YzIxs+XZKnK+IpZ0Pwzw0rJx6Z2LlpBMQI3+YQ=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
