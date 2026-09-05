From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.scs: add GaetanLepage to maintainers
Date: Sat, 05 Sep 2026 20:49:53 +0000
Message-ID: <560323.patch.7cd7f257db1d@nixpkgs.nixlore.dev>
In-Reply-To: <560323@nixpkgs.nixlore.dev>
References: <560323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560323/commits/7cd7f257db1d2fd3f5329de9dad6490395b91378
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scs/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scs/default.nix b/pkgs/development/python-modules/scs/default.nix
index 7b6cc3ccad9b..f12c9d71a435 100644
--- a/pkgs/development/python-modules/scs/default.nix
+++ b/pkgs/development/python-modules/scs/default.nix
@@ -69,6 +69,8 @@ buildPythonPackage (finalAttrs: {
     downloadPage = "https://github.com/bodono/scs-python";
     changelog = "https://github.com/bodono/scs-python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+    ];
   };
 })
