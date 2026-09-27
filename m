From: "Jade Wilk" <p.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlxtend: add jadewilk maintainer
Date: Sun, 27 Sep 2026 18:09:02 +0000
Message-ID: <567583.patch.d735a9d086fb@nixpkgs.nixlore.dev>
In-Reply-To: <567583@nixpkgs.nixlore.dev>
References: <567583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567583/commits/d735a9d086fb21fb36097c4258759f2f2d08662d
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlxtend/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mlxtend/default.nix b/pkgs/development/python-modules/mlxtend/default.nix
index 886238be38e4..5c07d3d086bd 100644
--- a/pkgs/development/python-modules/mlxtend/default.nix
+++ b/pkgs/development/python-modules/mlxtend/default.nix
@@ -65,7 +65,10 @@ buildPythonPackage rec {
     description = "Library of Python tools and extensions for data science";
     homepage = "https://github.com/rasbt/mlxtend";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ evax ];
+    maintainers = with lib.maintainers; [
+      evax
+      jadewilk
+    ];
     platforms = lib.platforms.unix;
   };
 }
