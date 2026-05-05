From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.menhir: coqPackages -> rocqPackages
Date: Tue, 05 May 2026 13:49:29 +0000
Message-ID: <516870.patch.793487d1862b@nixpkgs.nixlore.dev>
In-Reply-To: <516870@nixpkgs.nixlore.dev>
References: <516870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516870/commits/793487d1862bc556b722ad8cc9c6dcad9113680d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c76cd167986e864a9c6cc0e9b8101a71dc35067c)
---
 pkgs/development/ocaml-modules/menhir/lib.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/menhir/lib.nix b/pkgs/development/ocaml-modules/menhir/lib.nix
index 9742868c2ff1..54103efed2f3 100644
--- a/pkgs/development/ocaml-modules/menhir/lib.nix
+++ b/pkgs/development/ocaml-modules/menhir/lib.nix
@@ -2,12 +2,12 @@
   lib,
   buildDunePackage,
   ocaml,
-  coqPackages,
+  rocqPackages,
   version ? if lib.versionAtLeast ocaml.version "4.08" then "20250903" else "20231231",
 }:
 
 let
-  fetched = coqPackages.metaFetch {
+  fetched = rocqPackages.metaFetch {
     release."20231231".sha256 = "sha256-veB0ORHp6jdRwCyDDAfc7a7ov8sOeHUmiELdOFf/QYk=";
     release."20240715".sha256 = "sha256-9CSxAIm0aEXkwF+aj8u/bqLG30y5eDNz65EnohJPjzI=";
     release."20250903".sha256 = "sha256-ap1OvcvCAuqmFDwhPwMBosHs3cm5NxPW/w1J8AzWduk=";
