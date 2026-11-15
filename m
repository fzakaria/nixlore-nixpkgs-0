From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] soco-cli: 0.4.85 -> 0.4.90
Date: Sun, 15 Nov 2026 02:44:56 +0000
Message-ID: <588449.patch.65ed3e8f39f4@nixpkgs.nixlore.dev>
In-Reply-To: <588449@nixpkgs.nixlore.dev>
References: <588449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588449/commits/65ed3e8f39f422521ba0d3f05be76ab3da8f3f85
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/avantrec/soco-cli/blob/v0.4.90/CHANGELOG.txt
---
 pkgs/by-name/so/soco-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/soco-cli/package.nix b/pkgs/by-name/so/soco-cli/package.nix
index 522770cd7007..006c382a7d2d 100644
--- a/pkgs/by-name/so/soco-cli/package.nix
+++ b/pkgs/by-name/so/soco-cli/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "soco-cli";
-  version = "0.4.85";
+  version = "0.4.90";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "avantrec";
     repo = "soco-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g/tUK6S9uk4PxE3xscJag8fPYA2PdsCccfP+7Wi1ji0=";
+    hash = "sha256-CdLMaVtuFP7kgPtKlO9p+AZ5CqCpZOf6wShGHUMODFc=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
