From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/59] python3Packages.prototext-graph: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:54 +0000
Message-ID: <584769.patch.ceeb4f4c44ea@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/ceeb4f4c44eac159e33f37433ed2702310131343
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prototext-graph/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/prototext-graph/default.nix b/pkgs/development/python-modules/prototext-graph/default.nix
index dd241e76319a..1607b4960b81 100644
--- a/pkgs/development/python-modules/prototext-graph/default.nix
+++ b/pkgs/development/python-modules/prototext-graph/default.nix
@@ -9,7 +9,6 @@ buildPythonPackage {
   pname = "prototext-graph";
   inherit (reproto) src version cargoDeps;
   pyproject = true;
-  __structuredAttrs = true;
 
   # nixpkgs-update: no auto update
   # Built from reproto's source, at its version, with its vendored crates:
