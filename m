From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whitenoise: 6.9.0 -> 6.10.0
Date: Wed, 17 Sep 2025 05:15:15 +0000
Message-ID: <443659.patch.e117a70479dd@nixpkgs.nixlore.dev>
In-Reply-To: <443659@nixpkgs.nixlore.dev>
References: <443659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443659/commits/e117a70479ddd88c5ae92f7307eef667e2824242
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whitenoise/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/whitenoise/default.nix b/pkgs/development/python-modules/whitenoise/default.nix
index 7f82b11c3600..a30eb0ea6221 100644
--- a/pkgs/development/python-modules/whitenoise/default.nix
+++ b/pkgs/development/python-modules/whitenoise/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "whitenoise";
-  version = "6.9.0";
+  version = "6.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "evansd";
     repo = "whitenoise";
     tag = version;
-    hash = "sha256-UmM8Az22ql3uUpyY6jj7ky3LelmttFBqGMYlzlNRAHg=";
+    hash = "sha256-sc8UAeLTK3lLs16woGW/2gn0ECTARNW4tF4vlTGmIuU=";
   };
 
   build-system = [ setuptools ];
