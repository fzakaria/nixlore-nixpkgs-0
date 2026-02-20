From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xapp-thumbnailers: 1.2.9 -> master.mint22
Date: Fri, 20 Feb 2026 22:57:40 +0000
Message-ID: <492607.patch.07989d3e34a1@nixpkgs.nixlore.dev>
In-Reply-To: <492607@nixpkgs.nixlore.dev>
References: <492607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492607/commits/07989d3e34a141cc3e99aa50a7719fa40e27751e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xapp-thumbnailers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xa/xapp-thumbnailers/package.nix b/pkgs/by-name/xa/xapp-thumbnailers/package.nix
index 63b982718e13..02c198f467e4 100644
--- a/pkgs/by-name/xa/xapp-thumbnailers/package.nix
+++ b/pkgs/by-name/xa/xapp-thumbnailers/package.nix
@@ -32,14 +32,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "xapp-thumbnailers";
-  version = "1.2.9";
+  version = "master.mint22";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xapp-thumbnailers";
     tag = finalAttrs.version;
-    hash = "sha256-XlmWenp3BmGnmLGt9jauys9P92icsezjieHuyGVMisw=";
+    hash = "sha256-xmKXIW9tURcyG1R3BvdGpex4DAsSEHv7nzlZNzf5UZk=";
   };
 
   patches = [ ./meson.patch ];
