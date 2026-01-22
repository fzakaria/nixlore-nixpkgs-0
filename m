From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydash: 8.0.5 -> 8.0.6
Date: Thu, 22 Jan 2026 15:30:27 +0000
Message-ID: <482715.patch.686626956c04@nixpkgs.nixlore.dev>
In-Reply-To: <482715@nixpkgs.nixlore.dev>
References: <482715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482715/commits/686626956c045c386afdbb0d1cfacd482602bcd1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydash/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydash/default.nix b/pkgs/development/python-modules/pydash/default.nix
index 87c7972f15d7..7c88c7dd6b65 100644
--- a/pkgs/development/python-modules/pydash/default.nix
+++ b/pkgs/development/python-modules/pydash/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pydash";
-  version = "8.0.5";
+  version = "8.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dgilland";
     repo = "pydash";
     tag = "v${version}";
-    hash = "sha256-u8vLE0kjsnV2HNt3N3kmnaabgQzW3FcH4qxycNdv1Ls=";
+    hash = "sha256-8DPeM9Q9NrlVF9a6vIfJLGyyB2SrWpZZRHZKqU/DT2w=";
   };
 
   build-system = [ setuptools ];
