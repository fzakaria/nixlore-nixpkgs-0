From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/59] python3Packages.u-msgpack-python: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:23:06 +0000
Message-ID: <584769.patch.c58e06639710@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/c58e06639710a5fd4e570bc009bd03348ce9a8fd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/u-msgpack-python/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/u-msgpack-python/default.nix b/pkgs/development/python-modules/u-msgpack-python/default.nix
index 0d0d8d7a090b..9be1be74edde 100644
--- a/pkgs/development/python-modules/u-msgpack-python/default.nix
+++ b/pkgs/development/python-modules/u-msgpack-python/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage (finalAttrs: {
   version = "2.8.0";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     hash = "sha256-uAGoPW7XXm30HkRRi08qnCIdwtpLzVOA46D+2lILxho=";
