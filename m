From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yolink-api: 0.6.6 -> 0.7.2
Date: Mon, 07 Dec 2026 07:53:37 +0000
Message-ID: <598648.patch.712b401ce92c@nixpkgs.nixlore.dev>
In-Reply-To: <598648@nixpkgs.nixlore.dev>
References: <598648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598648/commits/712b401ce92cb2f6a0ffccbe970f1c49959d41d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yolink-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yolink-api/default.nix b/pkgs/development/python-modules/yolink-api/default.nix
index 59b8c78ca639..e9e7d6d820b5 100644
--- a/pkgs/development/python-modules/yolink-api/default.nix
+++ b/pkgs/development/python-modules/yolink-api/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "yolink-api";
-  version = "0.6.6";
+  version = "0.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "YoSmart-Inc";
     repo = "yolink-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M7PE1ykY6gJZ15toIfvREP636yLSz7Y2389wZJrTQZA=";
+    hash = "sha256-cjNNV/M5B7IvjF2mLWOO8JqcTJu2CTxrmJIkJAhDddY=";
   };
 
   build-system = [ setuptools ];
