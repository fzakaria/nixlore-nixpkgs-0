From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] python3Packages.ibind: remove explicit strictDeps
Date: Fri, 18 Sep 2026 14:02:54 +0000
Message-ID: <564599.patch.d8ab5fd05677@nixpkgs.nixlore.dev>
In-Reply-To: <564599@nixpkgs.nixlore.dev>
References: <564599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564599/commits/d8ab5fd05677acbc45e20dfc27325e309e435831
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ibind/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/ibind/default.nix b/pkgs/development/python-modules/ibind/default.nix
index 2917be3958ff..2dd1597e4275 100644
--- a/pkgs/development/python-modules/ibind/default.nix
+++ b/pkgs/development/python-modules/ibind/default.nix
@@ -22,7 +22,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.1.22";
   pyproject = true;
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
