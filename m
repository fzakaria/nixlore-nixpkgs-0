From: "macbucheron1" <nathandeprat@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.supabase-functions: 2.29.0 -> 2.33.0
Date: Wed, 20 May 2026 21:41:47 +0000
Message-ID: <522393.patch.e6c23944eb70@nixpkgs.nixlore.dev>
In-Reply-To: <522393@nixpkgs.nixlore.dev>
References: <522393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522393/commits/e6c23944eb707ab1f7e47a36b734a6971a265b65
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/supabase/supabase-py/blob/v2.33.0/CHANGELOG.md
---
 .../development/python-modules/supabase-functions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/supabase-functions/default.nix b/pkgs/development/python-modules/supabase-functions/default.nix
index 36738f53e2c2..4ff47e552ca3 100644
--- a/pkgs/development/python-modules/supabase-functions/default.nix
+++ b/pkgs/development/python-modules/supabase-functions/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "supabase-functions";
-  version = "2.29.0";
+  version = "2.33.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "supabase";
     repo = "supabase-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LaSlAYFvx/HHdfmc9J+KScVQ9JFGS98Yfihzn8F7t3g=";
+    hash = "sha256-8AGAAE+GsP07sRsjn9UAvLaH6t0kvmSOjLc8T1f/mEI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/functions";
