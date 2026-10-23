From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mwdblib: 4.7.0 -> 4.8.0
Date: Fri, 23 Oct 2026 20:25:53 +0000
Message-ID: <578033.patch.5a28746c7809@nixpkgs.nixlore.dev>
In-Reply-To: <578033@nixpkgs.nixlore.dev>
References: <578033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578033/commits/5a28746c7809c9de24a17128833ca6c28ec9e074
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CERT-Polska/mwdblib/compare/v4.7.0...v4.8.0

Changelog: https://github.com/CERT-Polska/mwdblib/releases/tag/v4.8.0
---
 pkgs/development/python-modules/mwdblib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mwdblib/default.nix b/pkgs/development/python-modules/mwdblib/default.nix
index cd2bc69f702b..ded767977fa9 100644
--- a/pkgs/development/python-modules/mwdblib/default.nix
+++ b/pkgs/development/python-modules/mwdblib/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mwdblib";
-  version = "4.7.0";
+  version = "4.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CERT-Polska";
     repo = "mwdblib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eP8q5G97vfe7eN3+/+UF7Qda5/xzwC/GRrTorucjEGo=";
+    hash = "sha256-K6izUFwzeVs7q0LCDz/pmb4Ghfm6hy/wDSpcYbg5wp0=";
   };
 
   build-system = [ setuptools ];
