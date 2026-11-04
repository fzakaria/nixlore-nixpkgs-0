From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.prefect: relax whenever
Date: Wed, 04 Nov 2026 00:25:38 +0000
Message-ID: <582922.patch.8e7dde06d62b@nixpkgs.nixlore.dev>
In-Reply-To: <582922@nixpkgs.nixlore.dev>
References: <582922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582922/commits/8e7dde06d62bdc15e51cc83f87be35ac1cba2ffd
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prefect caps whenever below 0.11 on Python >= 3.13.

Assisted-by: pi (deepseek-v4.1-flash)
---
 pkgs/development/python-modules/prefect/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
index 458baab4ad29..cd9397c5818c 100644
--- a/pkgs/development/python-modules/prefect/default.nix
+++ b/pkgs/development/python-modules/prefect/default.nix
@@ -119,6 +119,7 @@ buildPythonPackage (finalAttrs: {
     "certifi"
     "python-slugify"
     "websockets"
+    "whenever"
   ];
 
   nativeBuildInputs = [
