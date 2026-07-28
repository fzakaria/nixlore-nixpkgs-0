From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypng: 0.20231004.0 -> 0.20250521.0
Date: Tue, 28 Jul 2026 08:58:36 +0000
Message-ID: <546597.patch.716dc3f0a527@nixpkgs.nixlore.dev>
In-Reply-To: <546597@nixpkgs.nixlore.dev>
References: <546597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546597/commits/716dc3f0a527b0335f55dacf4a12c6325b7d7067
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypng/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypng/default.nix b/pkgs/development/python-modules/pypng/default.nix
index d618e3266bde..2652f45d43cd 100644
--- a/pkgs/development/python-modules/pypng/default.nix
+++ b/pkgs/development/python-modules/pypng/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pypng";
-  version = "0.20231004.0";
+  version = "0.20250521.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "drj11";
     repo = "pypng";
     tag = "pypng-${version}";
-    hash = "sha256-xNUI3yGfwmaccCxgljIZzgJ6YgNxcuOzCXDE7RFJP2I=";
+    hash = "sha256-Q1LXSHMM6pUKM0ZiuS1nYnlR4QKmXcN/K4raXTHr0Tg=";
   };
 
   build-system = [ setuptools ];
