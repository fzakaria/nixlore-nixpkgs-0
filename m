From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imbalanced-learn: fix build
Date: Tue, 24 Mar 2026 02:24:05 +0000
Message-ID: <502901.patch.000382bb9e48@nixpkgs.nixlore.dev>
In-Reply-To: <502901@nixpkgs.nixlore.dev>
References: <502901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502901/commits/000382bb9e48ef33c7c308d79b514c75008328bb
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imbalanced-learn/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/imbalanced-learn/default.nix b/pkgs/development/python-modules/imbalanced-learn/default.nix
index 794715cb4815..9d67a118e2f5 100644
--- a/pkgs/development/python-modules/imbalanced-learn/default.nix
+++ b/pkgs/development/python-modules/imbalanced-learn/default.nix
@@ -9,6 +9,7 @@
   numpy,
   pandas,
   scikit-learn,
+  sklearn-compat,
   scipy,
   tensorflow,
   threadpoolctl,
@@ -37,6 +38,7 @@ buildPythonPackage rec {
     joblib
     numpy
     scikit-learn
+    sklearn-compat
     scipy
     threadpoolctl
   ];
