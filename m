From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/59] python3Packages.fdp-scan: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:34 +0000
Message-ID: <584769.patch.de0a270ab65d@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/de0a270ab65d70fa3313b8873dc8502d74673e0a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fdp-scan/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/fdp-scan/default.nix b/pkgs/development/python-modules/fdp-scan/default.nix
index 2ce17a0328b5..aee492ee55a5 100644
--- a/pkgs/development/python-modules/fdp-scan/default.nix
+++ b/pkgs/development/python-modules/fdp-scan/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage {
   pname = "fdp-scan";
   inherit (reproto) src version cargoDeps;
   pyproject = true;
-  __structuredAttrs = true;
 
   # nixpkgs-update: no auto update
   # Built from reproto's source, at its version, with its vendored crates:
