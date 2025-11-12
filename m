From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocf: 0.9.0 -> 1.0.0
Date: Wed, 12 Nov 2025 00:36:51 +0000
Message-ID: <460816.patch.48d6affbe0d4@nixpkgs.nixlore.dev>
In-Reply-To: <460816@nixpkgs.nixlore.dev>
References: <460816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460816/commits/48d6affbe0d418c220e5e2acd0624859afb3866b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocf/default.nix b/pkgs/development/ocaml-modules/ocf/default.nix
index f1e5e2d48a42..e414003e772e 100644
--- a/pkgs/development/ocaml-modules/ocf/default.nix
+++ b/pkgs/development/ocaml-modules/ocf/default.nix
@@ -7,7 +7,7 @@
 
 buildDunePackage rec {
   pname = "ocf";
-  version = "0.9.0";
+  version = "1.0.0";
   duneVersion = "3";
   minimalOCamlVersion = "4.03";
   src = fetchFromGitLab {
@@ -15,7 +15,7 @@ buildDunePackage rec {
     owner = "zoggy";
     repo = "ocf";
     rev = version;
-    sha256 = "sha256-tTNpvncLO/WfcMbjqRfqzcdPv2Bd877fOU5AZlkkcXA=";
+    sha256 = "sha256-lvWQ33tOk9dXeZcM2UDsszN+EchS9fFqK5FmuMc1xck=";
   };
 
   propagatedBuildInputs = [ yojson ];
