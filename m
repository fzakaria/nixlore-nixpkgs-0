From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/59] python3Packages.prototext-codec: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:53 +0000
Message-ID: <584769.patch.ce53f3c0d81f@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/ce53f3c0d81fa3cd869cbc206668fcd08bde0ebe
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prototext-codec/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
index 1dddb6103000..8ae04e5e3c47 100644
--- a/pkgs/development/python-modules/prototext-codec/default.nix
+++ b/pkgs/development/python-modules/prototext-codec/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage {
   pname = "prototext-codec";
   inherit (reproto) src version cargoDeps;
   pyproject = true;
-  __structuredAttrs = true;
 
   # nixpkgs-update: no auto update
   # Built from reproto's source, at its version, with its vendored crates:
