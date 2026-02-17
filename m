From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.real-ladybug: 0.14.1 -> 0.14.3
Date: Tue, 17 Feb 2026 05:03:18 +0000
Message-ID: <491285.patch.9e33c59ffce6@nixpkgs.nixlore.dev>
In-Reply-To: <491285@nixpkgs.nixlore.dev>
References: <491285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491285/commits/9e33c59ffce6152ea95c70d4af3e2e2efea89f65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/real-ladybug/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/real-ladybug/default.nix b/pkgs/development/python-modules/real-ladybug/default.nix
index cf9709ce7adb..e074b3984262 100644
--- a/pkgs/development/python-modules/real-ladybug/default.nix
+++ b/pkgs/development/python-modules/real-ladybug/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "real-ladybug";
-  version = "0.14.1";
+  version = "0.14.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LadybugDB";
     repo = "ladybug";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Tq7a7XOKoxe0/cdZehNAEX4ENHIjMFdBBARNzZiuMM8=";
+    hash = "sha256-0EasuvUlknJ4gguTMOlLFZNxC4WEowyUwzUo6VtosaE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/tools/python_api";
