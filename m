From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl9Packages.zesty: 0.3 -> 0.4
Date: Mon, 26 Oct 2026 13:33:19 +0000
Message-ID: <579218.patch.418795e726e3@nixpkgs.nixlore.dev>
In-Reply-To: <579218@nixpkgs.nixlore.dev>
References: <579218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579218/commits/418795e726e361900a965c59ff213cebd7395eae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/ze/zesty/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix b/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix
index 863a25d8d2c5..ccf0a7fbc468 100644
--- a/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix
@@ -8,13 +8,13 @@
 
 mkTclDerivation (finalAttrs: {
   pname = "zesty";
-  version = "0.3";
+  version = "0.4";
 
   src = fetchFromGitHub {
     owner = "nico-robert";
     repo = "zesty";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TT6NXE2gNVoXrlVONvndrAkoUKH3kEZbuE9ncR37itc=";
+    hash = "sha256-FX7ub8DnkctRg5xd9GzWHADNshp40E6vhS4T94nLOdM=";
   };
 
   propagatedBuildInputs = [
