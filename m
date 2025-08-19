From: "Alexis Simon" <alxsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] remove maintainer: alxsimon
Date: Tue, 19 Aug 2025 08:10:40 +0000
Message-ID: <434934.patch.ae74ae411849@nixpkgs.nixlore.dev>
In-Reply-To: <434934@nixpkgs.nixlore.dev>
References: <434934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434934/commits/ae74ae4118491f9bdea4e825ba239233238908e0
X-GitHub-Login: alxsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/msprime/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/msprime/default.nix b/pkgs/development/python-modules/msprime/default.nix
index e998bd6141b7..e2b7b8cbab75 100644
--- a/pkgs/development/python-modules/msprime/default.nix
+++ b/pkgs/development/python-modules/msprime/default.nix
@@ -83,6 +83,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/tskit-dev/msprime";
     changelog = "https://github.com/tskit-dev/msprime/blob/${version}/CHANGELOG.md";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ alxsimon ];
+    maintainers = with maintainers; [ ];
   };
 }
