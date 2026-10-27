From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ezdxf: 1.4.4 -> 1.4.5
Date: Tue, 27 Oct 2026 01:38:28 +0000
Message-ID: <579481.patch.b03fe6b0aa89@nixpkgs.nixlore.dev>
In-Reply-To: <579481@nixpkgs.nixlore.dev>
References: <579481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579481/commits/b03fe6b0aa892237dd6082583c6bcd385754d8b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ezdxf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ezdxf/default.nix b/pkgs/development/python-modules/ezdxf/default.nix
index 170c28a2d2e0..b50c5f900c63 100644
--- a/pkgs/development/python-modules/ezdxf/default.nix
+++ b/pkgs/development/python-modules/ezdxf/default.nix
@@ -22,7 +22,7 @@
 }:
 
 buildPythonPackage rec {
-  version = "1.4.4";
+  version = "1.4.5";
   pname = "ezdxf";
 
   pyproject = true;
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "mozman";
     repo = "ezdxf";
     tag = "v${version}";
-    hash = "sha256-P/bwNEgtrZ4FzVx+xaYzbZfRxrWYguNYBvDdsp+tH7E=";
+    hash = "sha256-Wo2C31CPlY26EM4vhP73xJb8DyNZc2zOf0X+9J0MIHM=";
   };
 
   nativeBuildInputs = lib.optionals withGui [ qt6.wrapQtAppsHook ];
