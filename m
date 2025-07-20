From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.lmfit: change maintainers
Date: Sun, 20 Jul 2025 10:01:17 +0000
Message-ID: <426868.patch.6506f0789728@nixpkgs.nixlore.dev>
In-Reply-To: <426868@nixpkgs.nixlore.dev>
References: <426868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426868/commits/6506f07897287e6b0e1fbb457c36ece02ff76bbe
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/pull/426868#discussion_r2232923302
---
 pkgs/development/python-modules/lmfit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lmfit/default.nix b/pkgs/development/python-modules/lmfit/default.nix
index 9825021c6e2e..42fd29d3c2b6 100644
--- a/pkgs/development/python-modules/lmfit/default.nix
+++ b/pkgs/development/python-modules/lmfit/default.nix
@@ -63,6 +63,6 @@ buildPythonPackage rec {
     homepage = "https://lmfit.github.io/lmfit-py/";
     changelog = "https://github.com/lmfit/lmfit-py/releases/tag/${version}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ nomeata ];
+    maintainers = with lib.maintainers; [ doronbehar ];
   };
 }
