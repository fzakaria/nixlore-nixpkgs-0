From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toml-sort: 0.24.4 -> 0.25.0
Date: Tue, 20 Oct 2026 04:11:16 +0000
Message-ID: <576228.patch.d09b6178486d@nixpkgs.nixlore.dev>
In-Reply-To: <576228@nixpkgs.nixlore.dev>
References: <576228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576228/commits/d09b6178486df7eceb7709a9ac5bcbeba5eb9f5c
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toml-sort/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/toml-sort/package.nix b/pkgs/by-name/to/toml-sort/package.nix
index 0ecbb6ddfc94..d7569c0c4536 100644
--- a/pkgs/by-name/to/toml-sort/package.nix
+++ b/pkgs/by-name/to/toml-sort/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 let
-  version = "0.24.4";
+  version = "0.25.0";
 in
 python3Packages.buildPythonApplication {
   pname = "toml-sort";
@@ -15,12 +15,12 @@ python3Packages.buildPythonApplication {
     owner = "pappasam";
     repo = "toml-sort";
     tag = "v${version}";
-    hash = "sha256-3xuCnzZ6SKUclvyyWRxHUJy0xF1rnJYwWPZD0OKWFxQ=";
+    hash = "sha256-uEmIQq0Mc7dpDOzfhSgj6MY2EJMrn6MiT8SL1eYLtzE=";
   };
 
   build-system = [ python3Packages.poetry-core ];
 
-  dependencies = [ python3Packages.tomlkit ];
+  dependencies = [ python3Packages.tomlrt ];
 
   nativeCheckInputs = [ python3Packages.pytestCheckHook ];
 
