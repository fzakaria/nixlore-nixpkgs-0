From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.qcs-sdk-python: 0.26.2 -> 0.27.0
Date: Sun, 23 Aug 2026 07:51:23 +0000
Message-ID: <555661.patch.117a9c138f65@nixpkgs.nixlore.dev>
In-Reply-To: <555661@nixpkgs.nixlore.dev>
References: <555661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555661/commits/117a9c138f657220a3a39b94a5418cebe3c7479c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rigetti/qcs-sdk-rust/blob/lib/v0.27.0/crates/lib/CHANGELOG.md
---
 pkgs/development/python-modules/qcs-sdk-python/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/qcs-sdk-python/default.nix b/pkgs/development/python-modules/qcs-sdk-python/default.nix
index acabc8724c5a..987c2286a0f2 100644
--- a/pkgs/development/python-modules/qcs-sdk-python/default.nix
+++ b/pkgs/development/python-modules/qcs-sdk-python/default.nix
@@ -15,19 +15,19 @@
 
 buildPythonPackage rec {
   pname = "qcs-sdk-python";
-  version = "0.26.2";
+  version = "0.27.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rigetti";
     repo = "qcs-sdk-rust";
     tag = "lib/v${version}";
-    hash = "sha256-XqsxtFwQnAJHYMaR+uO8wzlxA+GtqfllJUCIt0l1i9o=";
+    hash = "sha256-78B6NVzaVlW7ItqaFs8UMrS+Jv/91S4N1pt1U8Zf078=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-ENWGL8N7shXYI31GDLu7SHqPhZUuIWWnYk/ziRoG9Gg=";
+    hash = "sha256-/Nk/edgOJIiL/5cwWF7sRUpzfXz/2aj31qXQd2JbSk8=";
   };
 
   buildAndTestSubdir = "crates/lib";
