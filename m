From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages_latest.uuuu: 0.3.0 -> 0.4.0
Date: Mon, 12 Jan 2026 19:13:14 +0000
Message-ID: <479449.patch.26182cb5d593@nixpkgs.nixlore.dev>
In-Reply-To: <479449@nixpkgs.nixlore.dev>
References: <479449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479449/commits/26182cb5d5933f12e9e5b9e63c883284a4374705
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/uuuu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/uuuu/default.nix b/pkgs/development/ocaml-modules/uuuu/default.nix
index 8965114543e7..9ce27cbf603a 100644
--- a/pkgs/development/ocaml-modules/uuuu/default.nix
+++ b/pkgs/development/ocaml-modules/uuuu/default.nix
@@ -10,11 +10,11 @@
 
 buildDunePackage rec {
   pname = "uuuu";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchurl {
     url = "https://github.com/mirage/uuuu/releases/download/v${version}/uuuu-${version}.tbz";
-    sha256 = "sha256:19n39yc7spgzpk9i70r0nhkwsb0bfbvbgpf8d863p0a3wgryhzkb";
+    sha256 = "sha256:sha256-5+GNk9s36ZocrAjuvlDIiQTq6WF9q0M8j3h/TakrGSg=";
   };
 
   postPatch = ''
