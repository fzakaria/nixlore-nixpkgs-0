From: "macbucheron1" <nathandeprat@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.postgrest: 2.29.0 -> 2.33.0
Date: Wed, 20 May 2026 21:41:44 +0000
Message-ID: <522393.patch.c5242f4eff5a@nixpkgs.nixlore.dev>
In-Reply-To: <522393@nixpkgs.nixlore.dev>
References: <522393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522393/commits/c5242f4eff5ad36b84a59649336ee69bb80c747b
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/supabase/supabase-py/blob/v2.33.0/CHANGELOG.md
---
 pkgs/development/python-modules/postgrest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/postgrest/default.nix b/pkgs/development/python-modules/postgrest/default.nix
index 94a735648f14..48bf6f2a56f5 100644
--- a/pkgs/development/python-modules/postgrest/default.nix
+++ b/pkgs/development/python-modules/postgrest/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "postgrest";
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
 
   sourceRoot = "${finalAttrs.src.name}/src/postgrest";
