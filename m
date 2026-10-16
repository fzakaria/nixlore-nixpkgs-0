From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl8Packages.rl_json: 0.17.7 -> 0.17.8
Date: Fri, 16 Oct 2026 22:41:15 +0000
Message-ID: <575018.patch.3bf64f5affae@nixpkgs.nixlore.dev>
In-Reply-To: <575018@nixpkgs.nixlore.dev>
References: <575018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575018/commits/3bf64f5affaee6de6ad4614ef83c58bd1dfff9b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix b/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
index 048ff5198197..963a975565f7 100644
--- a/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
+++ b/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rl_json";
-  version = "0.17.7";
+  version = "0.17.8";
 
   src = fetchFromGitHub {
     owner = "RubyLane";
     repo = "rl_json";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n1UWkMiBDsXny3avjtICfGVZnIn8DHCpYWh85/2sXi4=";
+    hash = "sha256-VN/hLjSVe1e7utIKsNZ0yG2ffW063UOIyezd7DKQ3Go=";
     fetchSubmodules = true;
   };
 
