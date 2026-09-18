From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/52] gitfourchette: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:23 +0000
Message-ID: <564645.patch.ce68837abe5e@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/ce68837abe5e1f664432a5fbc246a80266050c88
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitfourchette/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitfourchette/package.nix b/pkgs/by-name/gi/gitfourchette/package.nix
index 3712342a1052..829167668e3d 100644
--- a/pkgs/by-name/gi/gitfourchette/package.nix
+++ b/pkgs/by-name/gi/gitfourchette/package.nix
@@ -17,7 +17,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gitfourchette";
   version = "1.11.0";
   pyproject = true;
-  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
