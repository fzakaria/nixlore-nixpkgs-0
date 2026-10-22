From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.mcdreforged: 2.16.1 -> 2.16.2
Date: Thu, 22 Oct 2026 15:15:43 +0000
Message-ID: <577419.patch.f97218a5cd8a@nixpkgs.nixlore.dev>
In-Reply-To: <577419@nixpkgs.nixlore.dev>
References: <577419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577419/commits/f97218a5cd8ad878de6024f375ac33fe5f715d4f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5de95e079e7fc6a9ff2e270b54091cfa170654e3)
---
 pkgs/development/python-modules/mcdreforged/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcdreforged/default.nix b/pkgs/development/python-modules/mcdreforged/default.nix
index ba666c7be2b6..f513a88a4adc 100644
--- a/pkgs/development/python-modules/mcdreforged/default.nix
+++ b/pkgs/development/python-modules/mcdreforged/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mcdreforged";
-  version = "2.16.1";
+  version = "2.16.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MCDReforged";
     repo = "MCDReforged";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CTtBBd/BeLvFWR9MHPNnl0eMDj9PqVCigEvzax+Prjw=";
+    hash = "sha256-DwTAP7KfZECCmMrUxIBaPItdixqd+0bFJnpKYHeeDEI=";
   };
 
   build-system = [ setuptools ];
