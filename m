From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.mcdreforged: 2.16.0 -> 2.16.1
Date: Thu, 22 Oct 2026 15:15:42 +0000
Message-ID: <577419.patch.59601db776ac@nixpkgs.nixlore.dev>
In-Reply-To: <577419@nixpkgs.nixlore.dev>
References: <577419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577419/commits/59601db776ac3608f6231de7f40b9b0d9a3bcdef
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a3fa0106feb6a7656f8f76ac6729b74f589c6b8e)
---
 pkgs/development/python-modules/mcdreforged/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcdreforged/default.nix b/pkgs/development/python-modules/mcdreforged/default.nix
index 217e9ac7e4eb..ba666c7be2b6 100644
--- a/pkgs/development/python-modules/mcdreforged/default.nix
+++ b/pkgs/development/python-modules/mcdreforged/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mcdreforged";
-  version = "2.16.0";
+  version = "2.16.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MCDReforged";
     repo = "MCDReforged";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D/g3mLXEAOYimSjNrAfM3mIyTZenbkLKmanhfmV1InI=";
+    hash = "sha256-CTtBBd/BeLvFWR9MHPNnl0eMDj9PqVCigEvzax+Prjw=";
   };
 
   build-system = [ setuptools ];
