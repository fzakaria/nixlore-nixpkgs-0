From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liquidctl: 1.15.0 -> 1.16.0
Date: Tue, 10 Mar 2026 14:37:27 +0000
Message-ID: <498555.patch.b8ee423f4e61@nixpkgs.nixlore.dev>
In-Reply-To: <498555@nixpkgs.nixlore.dev>
References: <498555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498555/commits/b8ee423f4e61db01eea7099166c77866a4142155
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/liquidctl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/liquidctl/default.nix b/pkgs/development/python-modules/liquidctl/default.nix
index 111e4aad93e5..eb36719febb1 100644
--- a/pkgs/development/python-modules/liquidctl/default.nix
+++ b/pkgs/development/python-modules/liquidctl/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "liquidctl";
-  version = "1.15.0";
+  version = "1.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "liquidctl";
     repo = "liquidctl";
     tag = "v${version}";
-    hash = "sha256-ifYPUAF0lR9aCwiseNQZXbq+d+CXD/MwnZQhAM1TRLI=";
+    hash = "sha256-NN/LPcRwj1c9xIIBmNCSLkb+8LHPIqH/YuLPm3kxqEQ=";
   };
 
   nativeBuildInputs = [
