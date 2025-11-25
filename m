From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.repr: 0.7.0 -> 0.8.0
Date: Tue, 25 Nov 2025 19:26:51 +0000
Message-ID: <465033.patch.b3f5966611d7@nixpkgs.nixlore.dev>
In-Reply-To: <465033@nixpkgs.nixlore.dev>
References: <465033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465033/commits/b3f5966611d76ff2a13f966ef63032c3fa1df3b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/repr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/repr/default.nix b/pkgs/development/ocaml-modules/repr/default.nix
index ba9a0fc85729..eaa587557e29 100644
--- a/pkgs/development/ocaml-modules/repr/default.nix
+++ b/pkgs/development/ocaml-modules/repr/default.nix
@@ -12,13 +12,13 @@
 
 buildDunePackage rec {
   pname = "repr";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "mirage";
     repo = "repr";
     rev = version;
-    hash = "sha256-SM55m5NIaQ2UKAtznNFSt3LN4QA7As0DyTxVeQjOTjI=";
+    hash = "sha256-TMGGC1eevDqO4ksIFwHSjwZpfYTAnkqDTtwCgigXHLI=";
   };
 
   minimalOCamlVersion = "4.08";
