From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/59] python3Packages.tree-sitter-textproto: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:23:04 +0000
Message-ID: <584769.patch.1aa391161bdb@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/1aa391161bdbb4af742330e3a6af943b11e7870a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/tree-sitter-textproto/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/tree-sitter-textproto/default.nix b/pkgs/development/python-modules/tree-sitter-textproto/default.nix
index a1292d14fb69..78b5351bb2b2 100644
--- a/pkgs/development/python-modules/tree-sitter-textproto/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-textproto/default.nix
@@ -9,7 +9,6 @@ buildPythonPackage {
   pname = "tree-sitter-textproto";
   inherit (reproto) src version;
   pyproject = true;
-  __structuredAttrs = true;
 
   # nixpkgs-update: no auto update
   # Built from reproto's source, at its version, with its vendored crates:
