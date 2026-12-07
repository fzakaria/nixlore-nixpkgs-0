From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] humanbound: 2.15.0 -> 2.16.0
Date: Mon, 07 Dec 2026 23:02:46 +0000
Message-ID: <598992.patch.97e7d54d56ef@nixpkgs.nixlore.dev>
In-Reply-To: <598992@nixpkgs.nixlore.dev>
References: <598992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598992/commits/97e7d54d56ef4c219cfa93dd6425101be00a3953
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/humanbound/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/humanbound/default.nix b/pkgs/development/python-modules/humanbound/default.nix
index fbd32206d3f2..d79c19addfac 100644
--- a/pkgs/development/python-modules/humanbound/default.nix
+++ b/pkgs/development/python-modules/humanbound/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "humanbound";
-  version = "2.15.0";
+  version = "2.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "humanbound";
     repo = "humanbound";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EqoZfxHhIUFQcDGlA4rSx3vsChBZ8q09FgSHSdso0Vw=";
+    hash = "sha256-mBqkuXRw9eS4+tB4KUd+OazaE/9OTV4xydfiWUWOZAg=";
   };
 
   build-system = [ setuptools ];
