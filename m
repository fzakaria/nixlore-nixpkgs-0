From: "locnide" <locnide@alpaga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.hvplot: add locnide as maintainer
Date: Sun, 08 Mar 2026 14:55:05 +0000
Message-ID: <497925.patch.8b549ee0fbf2@nixpkgs.nixlore.dev>
In-Reply-To: <497925@nixpkgs.nixlore.dev>
References: <497925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497925/commits/8b549ee0fbf25cfbd0f89a69ddb36e736b048374
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hvplot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hvplot/default.nix b/pkgs/development/python-modules/hvplot/default.nix
index 2dd4ef7e7b55..245ed3c6d893 100644
--- a/pkgs/development/python-modules/hvplot/default.nix
+++ b/pkgs/development/python-modules/hvplot/default.nix
@@ -96,6 +96,6 @@ buildPythonPackage rec {
     homepage = "https://hvplot.pyviz.org";
     changelog = "https://github.com/holoviz/hvplot/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ locnide ];
   };
 }
