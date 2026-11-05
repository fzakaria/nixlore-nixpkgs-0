From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenovo-legion: 0.1.4-unstable-2026-10-24 -> 0.1.10-unstable-2026-12-09
Date: Thu, 05 Nov 2026 22:47:12 +0000
Message-ID: <583809.patch.cd5b34e515ad@nixpkgs.nixlore.dev>
In-Reply-To: <583809@nixpkgs.nixlore.dev>
References: <583809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583809/commits/cd5b34e515ad46c0ab0703b97b63c336f3f395c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lenovo-legion/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lenovo-legion/package.nix b/pkgs/by-name/le/lenovo-legion/package.nix
index b9e71ede8d8b..40bbbaef30ba 100644
--- a/pkgs/by-name/le/lenovo-legion/package.nix
+++ b/pkgs/by-name/le/lenovo-legion/package.nix
@@ -9,14 +9,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "lenovo-legion-app";
-  version = "0.1.4-unstable-2026-10-24";
+  version = "0.1.10-unstable-2026-12-09";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "johnfanv2";
     repo = "LenovoLegionLinux";
-    rev = "468d63e62e6fdb37286a9ff9fd139bb236029d7a";
-    hash = "sha256-/BUYyWMlJAf2fuuDchyv4Y+Pf/s7XgBsVC64x9MN6SI=";
+    rev = "305b8ecc575a8dad5c80bae1f0a4fcf9d593338a";
+    hash = "sha256-Pb19+LaH+iEkph0+c4m1entlbjOY1qnfCgxWYUz6B9E=";
   };
 
   sourceRoot = "${src.name}/python/legion_linux";
