From: "squat" <lserven@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.fastmcp: add squat to maintainers
Date: Wed, 15 Apr 2026 16:13:14 +0000
Message-ID: <510339.patch.7228a0c5f8a9@nixpkgs.nixlore.dev>
In-Reply-To: <510339@nixpkgs.nixlore.dev>
References: <510339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510339/commits/7228a0c5f8a920ef2ed79d3197f6d4b8480f4407
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: squat <lserven@gmail.com>
---
 pkgs/development/python-modules/fastmcp/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 0db79f07d235..ce55253e76d8 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -206,6 +206,9 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/PrefectHQ/fastmcp/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/PrefectHQ/fastmcp";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      squat
+    ];
   };
 })
