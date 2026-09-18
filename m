From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.iamdata: 0.1.202609171 -> 0.1.202609181
Date: Fri, 18 Sep 2026 06:52:08 +0000
Message-ID: <564459.patch.ec56797e23c9@nixpkgs.nixlore.dev>
In-Reply-To: <564459@nixpkgs.nixlore.dev>
References: <564459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564459/commits/ec56797e23c9958a3a0cf3cb7877e9e7c3ad0e21
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202609171...v0.1.202609181

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202609181
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 4c849956f0d3..6ca81fb64d6a 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202609171";
+  version = "0.1.202609181";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ugO2Soy3OgLXVFHwMZFnjbOVTd0/2ToUrnRi2Urxw0g=";
+    hash = "sha256-dVNJ/E9QZqIU7QU1qCa82kL0ZsFe7fPKrKR1viNmo70=";
   };
 
   __darwinAllowLocalNetworking = true;
