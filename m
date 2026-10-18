From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.signify: 0.9.2 -> 0.9.3
Date: Sun, 18 Oct 2026 09:46:08 +0000
Message-ID: <575545.patch.b833b23ae87e@nixpkgs.nixlore.dev>
In-Reply-To: <575545@nixpkgs.nixlore.dev>
References: <575545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575545/commits/b833b23ae87e7b38c6da6ab874195979b5585b9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/signify/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/signify/default.nix b/pkgs/development/python-modules/signify/default.nix
index 92a0b6f321fb..c64d4f26cf84 100644
--- a/pkgs/development/python-modules/signify/default.nix
+++ b/pkgs/development/python-modules/signify/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "signify";
-  version = "0.9.2";
+  version = "0.9.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ralphje";
     repo = "signify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ICmBzIbkynxRNojNQrQZoydMyFd6j3F1BLWN8VeB5dE=";
+    hash = "sha256-gE0j0P4BXVwntfvn7G3rHB0pnO/0RWkUDp+XWfRixLY=";
   };
 
   build-system = [ setuptools ];
