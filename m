From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mat2: remove unused stdenv
Date: Thu, 13 Aug 2026 13:05:33 +0000
Message-ID: <552289.patch.ab348805bf67@nixpkgs.nixlore.dev>
In-Reply-To: <552289@nixpkgs.nixlore.dev>
References: <552289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552289/commits/ab348805bf67c5c98ae7d9398d2154c39201e698
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mat2/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
index 7b5e6bddacba..f1a165d94cb6 100644
--- a/pkgs/development/python-modules/mat2/default.nix
+++ b/pkgs/development/python-modules/mat2/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   pytestCheckHook,
   fetchFromGitHub,
