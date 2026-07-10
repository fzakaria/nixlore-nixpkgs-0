From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitfetch: 1.3.3 -> 1.4.0
Date: Fri, 10 Jul 2026 15:36:34 +0000
Message-ID: <540411.patch.dbb519e93ab7@nixpkgs.nixlore.dev>
In-Reply-To: <540411@nixpkgs.nixlore.dev>
References: <540411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540411/commits/dbb519e93ab7eb55e838b8505c2ddaf1407a884d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitfetch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitfetch/package.nix b/pkgs/by-name/gi/gitfetch/package.nix
index 3e718dac5cc5..bde36d74a09b 100644
--- a/pkgs/by-name/gi/gitfetch/package.nix
+++ b/pkgs/by-name/gi/gitfetch/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gitfetch";
-  version = "1.3.3";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Matars";
     repo = "gitfetch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dVJdc0iqcl/+s3v+ui6XtKRlOuYoFVYWlG0GtTZLr5o=";
+    hash = "sha256-WiMLpdj9p4fGxdMUlsNnGv0METgrCtpaCvTVm2474oE=";
   };
 
   build-system = with python3Packages; [ setuptools ];
