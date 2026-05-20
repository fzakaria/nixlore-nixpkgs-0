From: "macbucheron1" <nathandeprat@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.supabase: 2.29.0 -> 2.33.0
Date: Wed, 20 May 2026 21:41:48 +0000
Message-ID: <522393.patch.b057fbeefd60@nixpkgs.nixlore.dev>
In-Reply-To: <522393@nixpkgs.nixlore.dev>
References: <522393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522393/commits/b057fbeefd600a65ffc2204ade05f4e7f6258f9d
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/supabase/supabase-py/blob/v2.33.0/CHANGELOG.md
---
 pkgs/development/python-modules/supabase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/supabase/default.nix b/pkgs/development/python-modules/supabase/default.nix
index 6e7048fc8178..d0a0846fce34 100644
--- a/pkgs/development/python-modules/supabase/default.nix
+++ b/pkgs/development/python-modules/supabase/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "supabase";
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
 
   sourceRoot = "${finalAttrs.src.name}/src/supabase";
