From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wiim: 0.1.7 -> 0.1.8
Date: Thu, 17 Sep 2026 23:59:47 +0000
Message-ID: <564382.patch.30601b4cca5b@nixpkgs.nixlore.dev>
In-Reply-To: <564382@nixpkgs.nixlore.dev>
References: <564382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564382/commits/30601b4cca5b34c5d176c3af4bb8d7b86ed54c34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wiim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wiim/default.nix b/pkgs/development/python-modules/wiim/default.nix
index f6ea82b00189..d583586f7204 100644
--- a/pkgs/development/python-modules/wiim/default.nix
+++ b/pkgs/development/python-modules/wiim/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "wiim";
-  version = "0.1.7";
+  version = "0.1.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Linkplay2020";
     repo = "wiim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FSNX+Y37hNIJEGN6sx/I4DS8ufDbSGkIeLGGP/9mTuI=";
+    hash = "sha256-zmlObtCbUNjr42qY5pe6cygSgwzSXOFs9s+OhCZFQxI=";
   };
 
   build-system = [ setuptools ];
