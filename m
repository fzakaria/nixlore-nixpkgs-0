From: =?utf-8?q?Th=C3=A9o_Bori?= <theobori@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodezator: 1.5.4 -> 1.5.5
Date: Mon, 16 Mar 2026 17:58:08 +0000
Message-ID: <500471.patch.8d3e47e18ce5@nixpkgs.nixlore.dev>
In-Reply-To: <500471@nixpkgs.nixlore.dev>
References: <500471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500471/commits/8d3e47e18ce5ab03263f9b676fb5abad8609e257
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nodezator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nodezator/package.nix b/pkgs/by-name/no/nodezator/package.nix
index 160b93d05317..c105468a7bda 100644
--- a/pkgs/by-name/no/nodezator/package.nix
+++ b/pkgs/by-name/no/nodezator/package.nix
@@ -6,14 +6,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nodezator";
-  version = "1.5.4";
+  version = "1.5.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "IndieSmiths";
     repo = "nodezator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kdkOAJB7cVaayJOzof7dV9EBczEoEKXzCM7TcY8Ex5g=";
+    hash = "sha256-9lEizhTwihv909xDgmcel9eCL7VfVDrWDtWghdjSH90=";
   };
 
   build-system = with python3Packages; [ setuptools ];
