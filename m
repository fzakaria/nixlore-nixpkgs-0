From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynx584: 0.9.0 -> 0.10.1
Date: Fri, 13 Nov 2026 20:46:45 +0000
Message-ID: <587831.patch.ffdf84c2da53@nixpkgs.nixlore.dev>
In-Reply-To: <587831@nixpkgs.nixlore.dev>
References: <587831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587831/commits/ffdf84c2da533be72e900bb4169c5c671316dfee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kk7ds/pynx584/compare/0.9.0...0.10.1

Changelog: https://github.com/kk7ds/pynx584/releases/tag/0.10.1
---
 pkgs/development/python-modules/pynx584/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynx584/default.nix b/pkgs/development/python-modules/pynx584/default.nix
index 10d671670ff7..cfa0422b6d87 100644
--- a/pkgs/development/python-modules/pynx584/default.nix
+++ b/pkgs/development/python-modules/pynx584/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pynx584";
-  version = "0.9.0";
+  version = "0.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "pynx584";
     tag = finalAttrs.version;
-    hash = "sha256-hTBi/muMmPrn7AVHQuuM3egADW+p18eFzU7l6bN/NkM=";
+    hash = "sha256-KZ5wdWIs5lnUPQyeWsP+iR4NtLLZZ1husFzNsu1keKI=";
   };
 
   build-system = [ setuptools ];
