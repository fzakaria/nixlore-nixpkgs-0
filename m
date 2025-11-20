From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xapp-thumbnailers: 1.2.8 -> 1.2.9
Date: Thu, 20 Nov 2025 00:40:00 +0000
Message-ID: <463336.patch.08307998f40e@nixpkgs.nixlore.dev>
In-Reply-To: <463336@nixpkgs.nixlore.dev>
References: <463336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463336/commits/08307998f40e5e62cb83a8841ba44201e00543c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xapp-thumbnailers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xa/xapp-thumbnailers/package.nix b/pkgs/by-name/xa/xapp-thumbnailers/package.nix
index 7b31fd51d2ac..cfca4324b39a 100644
--- a/pkgs/by-name/xa/xapp-thumbnailers/package.nix
+++ b/pkgs/by-name/xa/xapp-thumbnailers/package.nix
@@ -32,14 +32,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "xapp-thumbnailers";
-  version = "1.2.8";
+  version = "1.2.9";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xapp-thumbnailers";
     tag = version;
-    hash = "sha256-MX2TvtuOmqi8cpA/K8pSEPScUOXEmz++t7Xb/eDdb9c=";
+    hash = "sha256-XlmWenp3BmGnmLGt9jauys9P92icsezjieHuyGVMisw=";
   };
 
   patches = [ ./meson.patch ];
