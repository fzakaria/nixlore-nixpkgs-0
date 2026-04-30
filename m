From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytorch-lightning: 2.6.1 -> 2.6.4
Date: Thu, 30 Apr 2026 21:43:01 +0000
Message-ID: <515195.patch.d326d9ec6f33@nixpkgs.nixlore.dev>
In-Reply-To: <515195@nixpkgs.nixlore.dev>
References: <515195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515195/commits/d326d9ec6f33666b7de8b778194b465322d394ba
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Lightning-AI/pytorch-lightning/compare/2.6.1...2.6.4

Changelog: https://github.com/Lightning-AI/pytorch-lightning/releases/tag/2.6.4
---
 pkgs/development/python-modules/pytorch-lightning/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytorch-lightning/default.nix b/pkgs/development/python-modules/pytorch-lightning/default.nix
index 511278b7d6ea..c0c7ed6f83d9 100644
--- a/pkgs/development/python-modules/pytorch-lightning/default.nix
+++ b/pkgs/development/python-modules/pytorch-lightning/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytorch-lightning";
-  version = "2.6.1";
+  version = "2.6.4";
   pyproject = true;
 
   src = fetchFromGitHub {
