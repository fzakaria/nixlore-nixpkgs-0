From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] python3Packages.graph-tool: remove explicit strictDeps
Date: Fri, 18 Sep 2026 14:02:52 +0000
Message-ID: <564599.patch.3282b07399f8@nixpkgs.nixlore.dev>
In-Reply-To: <564599@nixpkgs.nixlore.dev>
References: <564599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564599/commits/3282b07399f8a48a267cb0d42582c79922c3a9f7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graph-tool/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index a0ab49d3c478..1130bc0eb069 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -39,8 +39,6 @@ buildPythonPackage (finalAttrs: {
   version = "3.6";
   pyproject = false;
 
-  strictDeps = true;
-
   __structuredAttrs = true;
 
   src = fetchurl {
