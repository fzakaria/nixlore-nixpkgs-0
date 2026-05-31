From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.visions: 0.8.1 -> 0.8.2
Date: Sun, 31 May 2026 17:32:08 +0000
Message-ID: <526434.patch.15c26c48517a@nixpkgs.nixlore.dev>
In-Reply-To: <526434@nixpkgs.nixlore.dev>
References: <526434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526434/commits/15c26c48517a05065163bf55d5d6513154febfb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/visions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/visions/default.nix b/pkgs/development/python-modules/visions/default.nix
index c922b0be801b..a4cf6471cc02 100644
--- a/pkgs/development/python-modules/visions/default.nix
+++ b/pkgs/development/python-modules/visions/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "visions";
-  version = "0.8.1";
+  version = "0.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dylan-profiler";
     repo = "visions";
     tag = "v${version}";
-    hash = "sha256-MHseb1XJ0t7jQ45VXKQclYPgddrzmJAC7cde8qqYhNQ=";
+    hash = "sha256-GcudMUF1N2W4OV9SYRiG7XN1RXJj/5zHPng3cRk+FnA=";
   };
 
   nativeBuildInputs = [ setuptools ];
