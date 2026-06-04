From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.rl_json: 0.16 -> 0.17.6
Date: Thu, 04 Jun 2026 09:33:01 +0000
Message-ID: <527899.patch.8894990e8af8@nixpkgs.nixlore.dev>
In-Reply-To: <527899@nixpkgs.nixlore.dev>
References: <527899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527899/commits/8894990e8af8dfc14095e479fc884b9ac30ef546
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix b/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
index dfc56bc68fd1..67a9717397ac 100644
--- a/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
+++ b/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rl_json";
-  version = "0.16";
+  version = "0.17.6";
 
   src = fetchFromGitHub {
     owner = "RubyLane";
     repo = "rl_json";
-    tag = finalAttrs.version;
-    hash = "sha256-rXr7x9Cr+gD938+NEPguvYVWH5s9bKccMobuZsb0IQY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-18WMNHzGn0Hio07zuuaINN85b82pNEIgeLjsRy9jQEs=";
     fetchSubmodules = true;
   };
 
