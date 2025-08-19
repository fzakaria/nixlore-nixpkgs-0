From: "Alexis Simon" <alxsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] remove maintainer: alxsimon
Date: Tue, 19 Aug 2025 08:10:39 +0000
Message-ID: <434934.patch.3e84510d4f53@nixpkgs.nixlore.dev>
In-Reply-To: <434934@nixpkgs.nixlore.dev>
References: <434934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434934/commits/3e84510d4f53cbe418e8636f46c38e5d0ab93a35
X-GitHub-Login: alxsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/newick/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/newick/default.nix b/pkgs/development/python-modules/newick/default.nix
index a45ae6c25294..7a0687c537c8 100644
--- a/pkgs/development/python-modules/newick/default.nix
+++ b/pkgs/development/python-modules/newick/default.nix
@@ -34,6 +34,6 @@ buildPythonPackage rec {
     description = "Python package to read and write the Newick format";
     homepage = "https://github.com/dlce-eva/python-newick";
     license = licenses.asl20;
-    maintainers = with maintainers; [ alxsimon ];
+    maintainers = with maintainers; [ ];
   };
 }
