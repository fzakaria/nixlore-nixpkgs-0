From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jaxtyping: 0.3.2 -> 0.3.3
Date: Wed, 01 Oct 2025 16:23:33 +0000
Message-ID: <447775.patch.7c068f6b23f9@nixpkgs.nixlore.dev>
In-Reply-To: <447775@nixpkgs.nixlore.dev>
References: <447775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447775/commits/7c068f6b23f905af5b0307cb9f3195ef93ebf35e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/jaxtyping/compare/v0.3.2...v0.3.3

Changelog: https://github.com/patrick-kidger/jaxtyping/releases/tag/v0.3.3
---
 pkgs/development/python-modules/jaxtyping/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jaxtyping/default.nix b/pkgs/development/python-modules/jaxtyping/default.nix
index 83d4ad031b7d..ef664dcbd8e9 100644
--- a/pkgs/development/python-modules/jaxtyping/default.nix
+++ b/pkgs/development/python-modules/jaxtyping/default.nix
@@ -23,14 +23,14 @@
 let
   self = buildPythonPackage rec {
     pname = "jaxtyping";
-    version = "0.3.2";
+    version = "0.3.3";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "google";
       repo = "jaxtyping";
       tag = "v${version}";
-      hash = "sha256-zRuTOt9PqFGDZbSGvkzxIWIi3z+vU0FmAEecPRcGy2w=";
+      hash = "sha256-92wvnlaGVppu8qNo8f7zw7be788hj8Mdi8KDfNQllwU=";
     };
 
     build-system = [ hatchling ];
