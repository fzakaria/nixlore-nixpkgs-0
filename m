From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cython: enable structuredAttrs, use finalAttrs
Date: Thu, 08 Oct 2026 16:10:24 +0000
Message-ID: <571781.patch.8e260b1ab8e6@nixpkgs.nixlore.dev>
In-Reply-To: <571781@nixpkgs.nixlore.dev>
References: <571781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571781/commits/8e260b1ab8e60740f8041d3832a84ff2ec420d05
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cython/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cython/default.nix b/pkgs/development/python-modules/cython/default.nix
index 48e5fe12daed..f57e57c48ffd 100644
--- a/pkgs/development/python-modules/cython/default.nix
+++ b/pkgs/development/python-modules/cython/default.nix
@@ -87,6 +87,8 @@ buildPythonPackage (finalAttrs: {
   # https://github.com/cython/cython/issues/5089
   setupHook = ./setup-hook.sh;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://cython.org";
     description = "Optimising static compiler for both the Python and the extended Cython programming languages";
