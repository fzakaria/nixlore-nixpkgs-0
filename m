From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.multi-demangle: 2.1.1 -> 2.1.2
Date: Fri, 04 Dec 2026 21:42:12 +0000
Message-ID: <597678.patch.89cfdf844870@nixpkgs.nixlore.dev>
In-Reply-To: <597678@nixpkgs.nixlore.dev>
References: <597678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597678/commits/89cfdf844870e7bb3b39771eda997b695e0acd2d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 79b8f7bca95b0a4d5a8afc1a38c6dfec8c15a988)
---
 pkgs/development/python-modules/multi-demangle/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/multi-demangle/default.nix b/pkgs/development/python-modules/multi-demangle/default.nix
index c5699e50a527..06e4c2424cfd 100644
--- a/pkgs/development/python-modules/multi-demangle/default.nix
+++ b/pkgs/development/python-modules/multi-demangle/default.nix
@@ -14,19 +14,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "multi-demangle";
-  version = "2.1.1";
+  version = "2.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AppThreat";
     repo = "multi-demangle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zzTgBfOR+GblrRNmTKgFMcY/rT4Dds5aszXblEhc428=";
+    hash = "sha256-96KCPD796iXp+OZVW8DM7Twf0AibLfKMO6Tf4jC46e8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-YTNsnrb6ev9mWE8WcSRZa1337ex2hjzm4QkJPdV3NPQ=";
+    hash = "sha256-c/pFyeAZmmB4RaK3zs9AqMnQdQuoa7iy5AGT4U/HT7M=";
   };
 
   build-system = [
