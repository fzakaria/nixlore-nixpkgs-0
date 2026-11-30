From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.altcha: 2.4.0 -> 2.5.0
Date: Mon, 30 Nov 2026 20:39:48 +0000
Message-ID: <595786.patch.e7d895d4057f@nixpkgs.nixlore.dev>
In-Reply-To: <595786@nixpkgs.nixlore.dev>
References: <595786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595786/commits/e7d895d4057f5bd3f8cf2646d465fc24e908af6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/altcha/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/altcha/default.nix b/pkgs/development/python-modules/altcha/default.nix
index 470205dee148..60721d6d8c92 100644
--- a/pkgs/development/python-modules/altcha/default.nix
+++ b/pkgs/development/python-modules/altcha/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "altcha";
-  version = "2.4.0";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "altcha-org";
     repo = "altcha-lib-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7bul56XDXyTjLb4v+7KgNYX0S6Kt8Z4uAlKOFqlUbbs=";
+    hash = "sha256-msckyvTqcgh0w4ez/GuTDpmCRLU5F1M92pSUZHhHHmU=";
   };
 
   build-system = [ setuptools ];
