From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toml-sort: 0.25.0 -> 0.26.0
Date: Mon, 23 Nov 2026 13:39:26 +0000
Message-ID: <592130.patch.2662f2b4377e@nixpkgs.nixlore.dev>
In-Reply-To: <592130@nixpkgs.nixlore.dev>
References: <592130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592130/commits/2662f2b4377e12e65d0f5e1fb5874233d40b6cf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toml-sort/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/toml-sort/package.nix b/pkgs/by-name/to/toml-sort/package.nix
index d7569c0c4536..13d81cc75f75 100644
--- a/pkgs/by-name/to/toml-sort/package.nix
+++ b/pkgs/by-name/to/toml-sort/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 let
-  version = "0.25.0";
+  version = "0.26.0";
 in
 python3Packages.buildPythonApplication {
   pname = "toml-sort";
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication {
     owner = "pappasam";
     repo = "toml-sort";
     tag = "v${version}";
-    hash = "sha256-uEmIQq0Mc7dpDOzfhSgj6MY2EJMrn6MiT8SL1eYLtzE=";
+    hash = "sha256-NBHBCq79/g+cgjmq3Qom/xRZQHpJwPpLSdM/Fe7FX40=";
   };
 
   build-system = [ python3Packages.poetry-core ];
