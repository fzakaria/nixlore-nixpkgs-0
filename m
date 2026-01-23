From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-core: 0.14.12 -> 0.14.14
Date: Fri, 23 Jan 2026 02:20:01 +0000
Message-ID: <482900.patch.0e699bf69850@nixpkgs.nixlore.dev>
In-Reply-To: <482900@nixpkgs.nixlore.dev>
References: <482900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482900/commits/0e699bf69850afe78cefbb6baf5db93d2dd0ebd1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-index-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-core/default.nix b/pkgs/development/python-modules/llama-index-core/default.nix
index 3abc057181ab..a35da3e59059 100644
--- a/pkgs/development/python-modules/llama-index-core/default.nix
+++ b/pkgs/development/python-modules/llama-index-core/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage rec {
   pname = "llama-index-core";
-  version = "0.14.12";
+  version = "0.14.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "run-llama";
     repo = "llama_index";
     tag = "v${version}";
-    hash = "sha256-grF9IToAMc3x5/40+u3lHU9RyjROWu1e3M6N1owq0f4=";
+    hash = "sha256-zPVkuUNPRkCJMR4gWq9ydre6xn2q7YKxJCjkohV3mE4=";
   };
 
   sourceRoot = "${src.name}/${pname}";
