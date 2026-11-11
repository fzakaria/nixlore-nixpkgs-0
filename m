From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mcdreforged: 2.16.2 -> 2.16.3
Date: Wed, 11 Nov 2026 02:45:36 +0000
Message-ID: <586530.patch.54d31994600d@nixpkgs.nixlore.dev>
In-Reply-To: <586530@nixpkgs.nixlore.dev>
References: <586530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586530/commits/54d31994600dcc9c95c5b79da7e40ee6ac6435a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcdreforged/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcdreforged/default.nix b/pkgs/development/python-modules/mcdreforged/default.nix
index f513a88a4adc..60aa9809544b 100644
--- a/pkgs/development/python-modules/mcdreforged/default.nix
+++ b/pkgs/development/python-modules/mcdreforged/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mcdreforged";
-  version = "2.16.2";
+  version = "2.16.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MCDReforged";
     repo = "MCDReforged";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DwTAP7KfZECCmMrUxIBaPItdixqd+0bFJnpKYHeeDEI=";
+    hash = "sha256-HqvShLKDVcpXlyMnVLUmzlqSo4VpH59ls7/iCpSH4CQ=";
   };
 
   build-system = [ setuptools ];
