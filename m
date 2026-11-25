From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.meep: 1.35.1 -> 1.36.0
Date: Wed, 25 Nov 2026 00:23:26 +0000
Message-ID: <592750.patch.add31189e45d@nixpkgs.nixlore.dev>
In-Reply-To: <592750@nixpkgs.nixlore.dev>
References: <592750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592750/commits/add31189e45d9e3c54dd528dab3577a3380badd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meep/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
index 7f9a79a2d778..980736c68e01 100644
--- a/pkgs/development/python-modules/meep/default.nix
+++ b/pkgs/development/python-modules/meep/default.nix
@@ -36,13 +36,13 @@ assert !lapack.isILP64;
 
 buildPythonPackage rec {
   pname = "meep";
-  version = "1.35.1";
+  version = "1.36.0";
 
   src = fetchFromGitHub {
     owner = "NanoComp";
     repo = "meep";
     tag = "v${version}";
-    hash = "sha256-Eq3yCn778ab3ymgkrbZfgixKUsXYla/CQWFrIiBTGzc=";
+    hash = "sha256-Xkfq6We8WlNEEctLqOxPJGv5hvMvshkLFy6Q5CzS7Jg=";
   };
 
   pyproject = false;
