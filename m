From: "macbucheron1" <nathandeprat@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.supabase-auth: 2.29.0 -> 2.33.0
Date: Wed, 20 May 2026 21:41:46 +0000
Message-ID: <522393.patch.b0c5678eb99a@nixpkgs.nixlore.dev>
In-Reply-To: <522393@nixpkgs.nixlore.dev>
References: <522393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522393/commits/b0c5678eb99ad938e76ad46ddfd1765287f12129
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/supabase/supabase-py/blob/v2.33.0/CHANGELOG.md
---
 pkgs/development/python-modules/supabase-auth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/supabase-auth/default.nix b/pkgs/development/python-modules/supabase-auth/default.nix
index bc576b2b9a49..71b6aedd9a7c 100644
--- a/pkgs/development/python-modules/supabase-auth/default.nix
+++ b/pkgs/development/python-modules/supabase-auth/default.nix
@@ -14,14 +14,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "supabase-auth";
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
 
   sourceRoot = "${finalAttrs.src.name}/src/auth";
