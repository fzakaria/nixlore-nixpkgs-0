From: "zehuajun" <zehuajun@zehuajun.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nitypes: remove zehuajun from maintainers
Date: Thu, 10 Dec 2026 01:47:49 +0000
Message-ID: <600121.patch.f47cfdb48816@nixpkgs.nixlore.dev>
In-Reply-To: <600121@nixpkgs.nixlore.dev>
References: <600121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600121/commits/f47cfdb4881680178b5cb58e2b6e8c03b0c0b4bd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e33dcd9ed9f5be52ea272df6294e1f94a1e4262)
---
 pkgs/development/python-modules/nitypes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nitypes/default.nix b/pkgs/development/python-modules/nitypes/default.nix
index 50354c10b3c2..c9b393cfe706 100644
--- a/pkgs/development/python-modules/nitypes/default.nix
+++ b/pkgs/development/python-modules/nitypes/default.nix
@@ -54,6 +54,6 @@ buildPythonPackage (finalAttrs: {
     description = "Data types for NI Python APIs";
     homepage = "https://github.com/ni/nitypes-python";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ zehuajun ];
+    maintainers = [ ];
   };
 })
