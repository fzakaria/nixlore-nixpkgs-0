From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/49] python3Packages.pybase91: remove redundant structuredAttrs
Date: Sat, 17 Oct 2026 12:31:41 +0000
Message-ID: <575230.patch.f73e7eac9fa4@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/f73e7eac9fa4f2d096d056865257e5b1bbc3e99c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybase91/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pybase91/default.nix b/pkgs/development/python-modules/pybase91/default.nix
index 3e4d59635eb0..ce0e42599595 100644
--- a/pkgs/development/python-modules/pybase91/default.nix
+++ b/pkgs/development/python-modules/pybase91/default.nix
@@ -12,7 +12,6 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pybase91";
-  __structuredAttrs = true;
   # The same source and vendored crates as the base91 command-line tool:
   # updating base91 updates both.
   inherit (base91) version src cargoDeps;
