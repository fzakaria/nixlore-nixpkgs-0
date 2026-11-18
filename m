From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] python3Packages.social-auth-app-django: 6.0.1 -> 7.2.0
Date: Wed, 18 Nov 2026 14:43:40 +0000
Message-ID: <589941.patch.bd1bac6b2566@nixpkgs.nixlore.dev>
In-Reply-To: <589941@nixpkgs.nixlore.dev>
References: <589941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589941/commits/bd1bac6b25669838467c1262b4d6f17563e7a342
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-social-auth/social-app-django/compare/6.0.1...7.2.0

Changelog: https://github.com/python-social-auth/social-app-django/blob/7.2.0/CHANGELOG.md
---
 .../python-modules/social-auth-app-django/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/social-auth-app-django/default.nix b/pkgs/development/python-modules/social-auth-app-django/default.nix
index cada6dfa304e..d913b2257662 100644
--- a/pkgs/development/python-modules/social-auth-app-django/default.nix
+++ b/pkgs/development/python-modules/social-auth-app-django/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "social-auth-app-django";
-  version = "6.0.1";
+  version = "7.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-social-auth";
     repo = "social-app-django";
     tag = finalAttrs.version;
-    hash = "sha256-5aZQcGPX93XITzJCgL+s5Jxep+qqVbYGvzMXDRpZXdY=";
+    hash = "sha256-7iuIydh1D9RcBdUmQyNtJe3ZzMcgfE7E8FFkC2LSYWI=";
   };
 
   build-system = [ setuptools ];
