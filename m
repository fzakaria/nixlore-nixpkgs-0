From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] python3Packages.hebi-py: remove explicit strictDeps
Date: Fri, 18 Sep 2026 14:02:53 +0000
Message-ID: <564599.patch.06cf1f64c2a1@nixpkgs.nixlore.dev>
In-Reply-To: <564599@nixpkgs.nixlore.dev>
References: <564599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564599/commits/06cf1f64c2a130e71df6c499d2defee880adcbdc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hebi-py/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/hebi-py/default.nix b/pkgs/development/python-modules/hebi-py/default.nix
index 1a499724a11a..4ff0454bcb13 100644
--- a/pkgs/development/python-modules/hebi-py/default.nix
+++ b/pkgs/development/python-modules/hebi-py/default.nix
@@ -22,7 +22,6 @@ buildPythonPackage (finalAttrs: {
   };
 
   __structuredAttrs = true;
-  strictDeps = true;
   build-system = [
     setuptools
     patchelfUnstable # Depends on --clear-execstack which is not in any tagged release yet
