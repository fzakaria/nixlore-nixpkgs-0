From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gurobi: 13.0.3 -> 14.0.0
Date: Sun, 29 Nov 2026 20:08:58 +0000
Message-ID: <595200.patch.05e093c863da@nixpkgs.nixlore.dev>
In-Reply-To: <595200@nixpkgs.nixlore.dev>
References: <595200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595200/commits/05e093c863da139402cbc8c56024720990aa5ca7
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gurobi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gu/gurobi/package.nix b/pkgs/by-name/gu/gurobi/package.nix
index 2c232c4cec0d..067d3142e674 100644
--- a/pkgs/by-name/gu/gurobi/package.nix
+++ b/pkgs/by-name/gu/gurobi/package.nix
@@ -16,14 +16,14 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "gurobi";
-  version = "13.0.3";
+  version = "14.0.0";
 
   src = fetchurl {
     url = "https://packages.gurobi.com/${lib.versions.majorMinor version}/gurobi${version}_${platform}.tar.gz";
     hash =
       {
-        aarch64-linux = "sha256-8Hlw047emSVkhHXat1K3qBwvIYVHknc0QLgfIZ0aMiQ=";
-        x86_64-linux = "sha256-LhaQNTWi22fBvhTwdd+lMs8dTVlh10LR+YlBVtj0xvE=";
+        aarch64-linux = "sha256-7IL2kwAPUPy0rYuTuyeYiyqKKgqDLyvTQaGGx/hxIyc=";
+        x86_64-linux = "sha256-gwlPk8MOcoPFXJSrqbQQJJEvcBEHWlALVQyDu3eQVBI=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
