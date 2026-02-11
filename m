From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymdstat: 0.4.3 -> 0.5.1
Date: Wed, 11 Feb 2026 15:08:27 +0000
Message-ID: <489435.patch.4120e574484f@nixpkgs.nixlore.dev>
In-Reply-To: <489435@nixpkgs.nixlore.dev>
References: <489435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489435/commits/4120e574484f781fe05dd2187daa998d3eff00eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymdstat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymdstat/default.nix b/pkgs/development/python-modules/pymdstat/default.nix
index badacf8cd9bb..6034ae975ce1 100644
--- a/pkgs/development/python-modules/pymdstat/default.nix
+++ b/pkgs/development/python-modules/pymdstat/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pymdstat";
-  version = "0.4.3";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nicolargo";
     repo = "pymdstat";
     rev = "v${version}";
-    hash = "sha256-ifQZXc+it/UTltHc1ZL2zxJu7GvAxYzzmB4D+mCqEoE=";
+    hash = "sha256-ZpAXD77bNJ+YpXCW0es7jR+Hs3uDDfxWVeHiWz3sDRs=";
   };
 
   build-system = [ setuptools ];
