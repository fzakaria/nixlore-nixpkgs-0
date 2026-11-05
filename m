From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages.elpi:_3.9.2_=E2=86=92_4.0.1?=
Date: Thu, 05 Nov 2026 13:54:53 +0000
Message-ID: <583620.patch.9ec756839df8@nixpkgs.nixlore.dev>
In-Reply-To: <583620@nixpkgs.nixlore.dev>
References: <583620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583620/commits/9ec756839df8b314838bc0d9541a7f111cb63615
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 101074f16fb1ff284cfbdc95190b9af9be816743)
---
 pkgs/development/ocaml-modules/elpi/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
index b564d9969b97..dcbec77b0ccb 100644
--- a/pkgs/development/ocaml-modules/elpi/default.nix
+++ b/pkgs/development/ocaml-modules/elpi/default.nix
@@ -16,7 +16,7 @@
   ppx_deriving_0_33,
   ppx_optcomp,
   rocqPackages,
-  version ? if lib.versionAtLeast ocaml.version "4.13" then "3.9.2" else "1.20.0",
+  version ? if lib.versionAtLeast ocaml.version "4.13" then "4.0.1" else "1.20.0",
 }:
 
 let
@@ -28,6 +28,7 @@ in
 
 let
   fetched = rocqPackages.metaFetch {
+    release."4.0.1".hash = "sha256-jtWC3orRI2S/QEiF0NHUYz20MPO0nxePJrvp7s9fDi8=";
     release."3.9.2".hash = "sha256-aagDRp1wKfz7lOpM7fOezX8Tr5Dln2nn9ciWdPVwd8E=";
     release."3.8.0".hash = "sha256-hMJ9CX0CRHiWRDHM8t8oWvKSRip9Z0OyyKX4vV8vDNQ=";
     release."3.7.1".sha256 = "sha256-AQn0T9bAj17tAcVZdl3PTj4ri0fCXQJvAVN1dFn19GY=";
