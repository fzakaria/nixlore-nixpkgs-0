From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fromager: 0.103.0 -> 0.104.0
Date: Sun, 22 Nov 2026 19:31:30 +0000
Message-ID: <591820.patch.4f20b33a17bc@nixpkgs.nixlore.dev>
In-Reply-To: <591820@nixpkgs.nixlore.dev>
References: <591820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591820/commits/4f20b33a17bca6ae2bce322e1989d3aa88d39835
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fromager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/fromager/package.nix b/pkgs/by-name/fr/fromager/package.nix
index 46545ba24559..34a2e4defa43 100644
--- a/pkgs/by-name/fr/fromager/package.nix
+++ b/pkgs/by-name/fr/fromager/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fromager";
-  version = "0.103.0";
+  version = "0.104.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-wheel-build";
     repo = "fromager";
     tag = finalAttrs.version;
-    hash = "sha256-0errYzOdvjMDiSU9XF2n6fVIBheH3YIafihEyifJ4Ao=";
+    hash = "sha256-2KfWEM+ij2f6Nx6cEIPzgDDxvjIPu0b+7RH8YDOLlX0=";
   };
 
   build-system = with python3Packages; [
