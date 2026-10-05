From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl9Packages.rl_json: 0.17.6 -> 0.17.7
Date: Mon, 05 Oct 2026 20:14:23 +0000
Message-ID: <570610.patch.ad30e2639b29@nixpkgs.nixlore.dev>
In-Reply-To: <570610@nixpkgs.nixlore.dev>
References: <570610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570610/commits/ad30e2639b2939e7c4f904da2d262a279e74fdda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix b/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
index 67a9717397ac..155c65d5adf8 100644
--- a/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
+++ b/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rl_json";
-  version = "0.17.6";
+  version = "0.17.7";
 
   src = fetchFromGitHub {
     owner = "RubyLane";
     repo = "rl_json";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-18WMNHzGn0Hio07zuuaINN85b82pNEIgeLjsRy9jQEs=";
+    hash = "sha256-n1UWkMiBDsXny3avjtICfGVZnIn8DHCpYWh85/2sXi4=";
     fetchSubmodules = true;
   };
 
