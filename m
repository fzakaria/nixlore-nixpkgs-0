From: "locnide" <locnide@alpaga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.panel: add locnide as maintainer
Date: Sat, 07 Mar 2026 16:59:17 +0000
Message-ID: <497638.patch.0da28f452f9f@nixpkgs.nixlore.dev>
In-Reply-To: <497638@nixpkgs.nixlore.dev>
References: <497638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497638/commits/0da28f452f9ff64bd90422c8def5cd6ca7c06c34
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/panel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/panel/default.nix b/pkgs/development/python-modules/panel/default.nix
index b5235334a211..0d8cf0ae4975 100644
--- a/pkgs/development/python-modules/panel/default.nix
+++ b/pkgs/development/python-modules/panel/default.nix
@@ -67,6 +67,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/holoviz/panel";
     changelog = "https://github.com/holoviz/panel/releases/tag/v${version}";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ locnide ];
   };
 }
