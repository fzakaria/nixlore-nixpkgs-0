From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.livisi: 1.0.2 -> 1.0.3
Date: Wed, 23 Sep 2026 23:33:20 +0000
Message-ID: <566356.patch.cbc7545f45c8@nixpkgs.nixlore.dev>
In-Reply-To: <566356@nixpkgs.nixlore.dev>
References: <566356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566356/commits/cbc7545f45c82b36d142a1dd34c21be4e4c6ff57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/livisi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/livisi/default.nix b/pkgs/development/python-modules/livisi/default.nix
index 123256590a87..69746e597931 100644
--- a/pkgs/development/python-modules/livisi/default.nix
+++ b/pkgs/development/python-modules/livisi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "livisi";
-  version = "1.0.2";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "planbnet";
     repo = "livisi";
     tag = "v${version}";
-    hash = "sha256-dInlvC+klwLRzJyPtAPweLG+ggWINcE4ENfKy3VgP3I=";
+    hash = "sha256-EiPq2eyqClwO3kwQKw7ZsuLVrq6QG55IY4OIWSQW0WA=";
   };
 
   build-system = [ setuptools ];
