From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] python3Packages.python3-sipsimple: remove explicit strictDeps
Date: Fri, 18 Sep 2026 14:03:02 +0000
Message-ID: <564599.patch.c93f8d9f3916@nixpkgs.nixlore.dev>
In-Reply-To: <564599@nixpkgs.nixlore.dev>
References: <564599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564599/commits/c93f8d9f3916f2644706bdba33e8c629fa7ad1b4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python3-sipsimple/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/python3-sipsimple/default.nix b/pkgs/development/python-modules/python3-sipsimple/default.nix
index d58c3525efb5..4294846dc3b4 100644
--- a/pkgs/development/python-modules/python3-sipsimple/default.nix
+++ b/pkgs/development/python-modules/python3-sipsimple/default.nix
@@ -59,8 +59,6 @@ buildPythonPackage (finalAttrs: {
       --replace-fail '__version__ = "5.3.3"' '__version__ = "${finalAttrs.version}"'
   '';
 
-  strictDeps = true;
-
   nativeBuildInputs = [
     pkg-config
   ];
