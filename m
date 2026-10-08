From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygmo: fix license
Date: Thu, 08 Oct 2026 12:26:07 +0000
Message-ID: <571699.patch.ffde0e9b416c@nixpkgs.nixlore.dev>
In-Reply-To: <571699@nixpkgs.nixlore.dev>
References: <571699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571699/commits/ffde0e9b416c96388d35a40a605af61f951ebc01
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/pygmo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pygmo/default.nix b/pkgs/development/python-modules/pygmo/default.nix
index af1195baf61b..1ea72859fc26 100644
--- a/pkgs/development/python-modules/pygmo/default.nix
+++ b/pkgs/development/python-modules/pygmo/default.nix
@@ -49,7 +49,7 @@ toPythonModule (
     meta = {
       description = "Parallel optimisation for Python";
       homepage = "https://github.com/esa/pygmo2";
-      license = lib.licenses.gpl3Plus;
+      license = lib.licenses.mpl20;
       maintainers = [ ];
     };
   }
