From: "zehuajun" <zehuajun@zehuajun.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nitypes: remove zehuajun from maintainers
Date: Thu, 10 Dec 2026 00:43:48 +0000
Message-ID: <600110.patch.9e33dcd9ed9f@nixpkgs.nixlore.dev>
In-Reply-To: <600110@nixpkgs.nixlore.dev>
References: <600110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600110/commits/9e33dcd9ed9f5be52ea272df6294e1f94a1e4262
X-GitHub-Login: zehuajun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
