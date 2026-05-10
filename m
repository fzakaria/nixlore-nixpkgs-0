From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.icdiff: 2.0.9 -> 2.0.10
Date: Sun, 10 May 2026 05:50:33 +0000
Message-ID: <518594.patch.41bbc5150090@nixpkgs.nixlore.dev>
In-Reply-To: <518594@nixpkgs.nixlore.dev>
References: <518594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518594/commits/41bbc5150090756870b3e1ac96f3f0367094e797
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/icdiff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/icdiff/default.nix b/pkgs/development/python-modules/icdiff/default.nix
index 2f66930dacd0..10f144ce1df4 100644
--- a/pkgs/development/python-modules/icdiff/default.nix
+++ b/pkgs/development/python-modules/icdiff/default.nix
@@ -16,14 +16,14 @@ in
 
 buildPythonPackage rec {
   pname = "icdiff";
-  version = "2.0.9";
+  version = "2.0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jeffkaufman";
     repo = "icdiff";
     tag = "release-${version}";
-    hash = "sha256-SbgUBWaNT8akYKXYef/94vqZqJannZv+TxfbCnHKQtw=";
+    hash = "sha256-7/EvuHNWE9kdb35TFuqT8ShjyciodsRNkBMG0WvTy1c=";
   };
 
   patches = [ ./0001-Don-t-test-black-or-flake8.patch ];
