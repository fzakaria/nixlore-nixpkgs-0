From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.speechbrain: 1.1.1 -> 1.1.2
Date: Thu, 15 Oct 2026 05:44:56 +0000
Message-ID: <574257.patch.6e7038a93331@nixpkgs.nixlore.dev>
In-Reply-To: <574257@nixpkgs.nixlore.dev>
References: <574257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574257/commits/6e7038a933319b32bf407c69b82d6c5dee6d4627
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/speechbrain/speechbrain/compare/v1.1.1...v1.1.2

Changelog: https://github.com/speechbrain/speechbrain/releases/tag/v1.1.2
---
 pkgs/development/python-modules/speechbrain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/speechbrain/default.nix b/pkgs/development/python-modules/speechbrain/default.nix
index cfc255e1eefa..c18e979e544c 100644
--- a/pkgs/development/python-modules/speechbrain/default.nix
+++ b/pkgs/development/python-modules/speechbrain/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "speechbrain";
-  version = "1.1.1";
+  version = "1.1.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "speechbrain";
     repo = "speechbrain";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PpUnlg9/FQRm5PvVuFjA2xPi4RemKHIIN+E90NOPm1g=";
+    hash = "sha256-/m3wv4Umfgniuw1AVlO9EX2t4+JNJmcX10JPqlxhw1U=";
   };
 
   build-system = [ setuptools ];
