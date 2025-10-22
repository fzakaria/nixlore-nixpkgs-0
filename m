From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.google-auth: 2.40.3 -> 2.41.1
Date: Wed, 22 Oct 2025 18:48:31 +0000
Message-ID: <454637.patch.e9f4cabab676@nixpkgs.nixlore.dev>
In-Reply-To: <454637@nixpkgs.nixlore.dev>
References: <454637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454637/commits/e9f4cabab6762b9db48913ebb0480b7f93f9ce55
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/googleapis/google-auth-library-python/releases/tag/v2.41.1
https://github.com/googleapis/google-auth-library-python/compare/v2.40.3...v2.41.1
---
 pkgs/development/python-modules/google-auth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
index e0389c8f8f41..d9e435c32486 100644
--- a/pkgs/development/python-modules/google-auth/default.nix
+++ b/pkgs/development/python-modules/google-auth/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "google-auth";
-  version = "2.40.3";
+  version = "2.41.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-auth-library-python";
     tag = "v${version}";
-    hash = "sha256-X1HTh24oos2GUxB9DDLtNH7BsBRLD0S/ngjsDAQYvhI=";
+    hash = "sha256-EPiI3cJy+NkT1oyKZJKcvQwAb64UQZDSNfWorZjIew8=";
   };
 
   build-system = [ setuptools ];
