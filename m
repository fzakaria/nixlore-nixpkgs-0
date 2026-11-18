From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rembg: 2.0.86 -> 2.0.90
Date: Wed, 18 Nov 2026 04:59:50 +0000
Message-ID: <589754.patch.d75ffbb79d4e@nixpkgs.nixlore.dev>
In-Reply-To: <589754@nixpkgs.nixlore.dev>
References: <589754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589754/commits/d75ffbb79d4e8dbe79ae672d1c20cffabba13b33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rembg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rembg/default.nix b/pkgs/development/python-modules/rembg/default.nix
index 393382b2b84d..c3cba322291f 100644
--- a/pkgs/development/python-modules/rembg/default.nix
+++ b/pkgs/development/python-modules/rembg/default.nix
@@ -46,14 +46,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "rembg";
-  version = "2.0.86";
+  version = "2.0.90";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "danielgatis";
     repo = "rembg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0zs5tr0vr7KwIEZeH/15/V9Z1wZ80nNF13rHfKvBvr4=";
+    hash = "sha256-VJVvzcfbNsFd8gz282Ta0VvjONlDAoSmuWXY3uvYeBI=";
   };
 
   env.POETRY_DYNAMIC_VERSIONING_BYPASS = finalAttrs.version;
