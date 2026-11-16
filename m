From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.openpyxl: adopt
Date: Mon, 16 Nov 2026 01:25:19 +0000
Message-ID: <588837.patch.ab641622302b@nixpkgs.nixlore.dev>
In-Reply-To: <588837@nixpkgs.nixlore.dev>
References: <588837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588837/commits/ab641622302be1f66e34b05f3b9aa7de17276db1
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/development/python-modules/openpyxl/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/openpyxl/default.nix b/pkgs/development/python-modules/openpyxl/default.nix
index 717eb0391cb9..00aa8864f6fa 100644
--- a/pkgs/development/python-modules/openpyxl/default.nix
+++ b/pkgs/development/python-modules/openpyxl/default.nix
@@ -50,6 +50,9 @@ buildPythonPackage rec {
     homepage = "https://openpyxl.pages.heptapod.net/openpyxl/";
     changelog = "https://foss.heptapod.net/openpyxl/openpyxl/-/blob/${version}/doc/changes.rst";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ lihop ];
+    maintainers = with lib.maintainers; [
+      lihop
+      colinxu2020
+    ];
   };
 }
