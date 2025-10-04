From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heisenbridge: 1.15.3 -> 1.15.4
Date: Sat, 04 Oct 2025 17:48:00 +0000
Message-ID: <448584.patch.9449d16bf6fc@nixpkgs.nixlore.dev>
In-Reply-To: <448584@nixpkgs.nixlore.dev>
References: <448584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448584/commits/9449d16bf6fc91cfcc6b0eef0cf94072dbfd82d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heisenbridge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/heisenbridge/package.nix b/pkgs/by-name/he/heisenbridge/package.nix
index 18c80d69b3f6..5b23a814b16d 100644
--- a/pkgs/by-name/he/heisenbridge/package.nix
+++ b/pkgs/by-name/he/heisenbridge/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "heisenbridge";
-  version = "1.15.3";
+  version = "1.15.4";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "hifi";
     repo = "heisenbridge";
     tag = "v${version}";
-    sha256 = "sha256-wH3IZcY4CtawEicKCkFMh055SM0chYHsPKxYess9II0=";
+    sha256 = "sha256-Aan3dtixy1xT9kPU/XxgbUvri9NS/WKiO/atmpPY/m8=";
   };
 
   postPatch = ''
