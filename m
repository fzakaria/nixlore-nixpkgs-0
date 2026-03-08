From: "locnide" <locnide@alpaga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.datashader: add locnide as maintainer
Date: Sun, 08 Mar 2026 15:57:07 +0000
Message-ID: <497939.patch.25cd5546734d@nixpkgs.nixlore.dev>
In-Reply-To: <497939@nixpkgs.nixlore.dev>
References: <497939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497939/commits/25cd5546734d90b1dddf290a4d1f9779ffab55c5
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datashader/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datashader/default.nix b/pkgs/development/python-modules/datashader/default.nix
index 71fa33b6511c..6c60062871df 100644
--- a/pkgs/development/python-modules/datashader/default.nix
+++ b/pkgs/development/python-modules/datashader/default.nix
@@ -71,6 +71,9 @@ buildPythonPackage rec {
     homepage = "https://datashader.org";
     changelog = "https://github.com/holoviz/datashader/blob/${src.tag}/CHANGELOG.rst";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ nickcao ];
+    maintainers = with lib.maintainers; [
+      nickcao
+      locnide
+    ];
   };
 }
