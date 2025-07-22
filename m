From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.xenstore_transport: 1.4.0 -> 1.5.0
Date: Tue, 22 Jul 2025 13:52:13 +0000
Message-ID: <427449.patch.bad838babf8e@nixpkgs.nixlore.dev>
In-Reply-To: <427449@nixpkgs.nixlore.dev>
References: <427449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427449/commits/bad838babf8e72e8aa75c074aa35982af482fc6c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/xenstore_transport/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/xenstore_transport/default.nix b/pkgs/development/ocaml-modules/xenstore_transport/default.nix
index 19dbaf30a080..c8c9663831ae 100644
--- a/pkgs/development/ocaml-modules/xenstore_transport/default.nix
+++ b/pkgs/development/ocaml-modules/xenstore_transport/default.nix
@@ -8,7 +8,7 @@
 
 buildDunePackage rec {
   pname = "xenstore_transport";
-  version = "1.4.0";
+  version = "1.5.0";
 
   minimalOCamlVersion = "4.08";
   duneVersion = "3";
@@ -17,7 +17,7 @@ buildDunePackage rec {
     owner = "xapi-project";
     repo = "ocaml-xenstore-clients";
     rev = "v${version}";
-    sha256 = "sha256-8dN8dgwhVrBgjmPHxFfPvmDlhz7eUaG0R0M8ACNhhFk=";
+    sha256 = "sha256-tnz+dZ3EdzDVTGAe4y7OveXuVEUSh1aJxJabHM4zHTI=";
   };
 
   propagatedBuildInputs = [
