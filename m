From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] mackup: 0.11.3 -> 0.11.4
Date: Thu, 05 Feb 2026 16:52:18 +0000
Message-ID: <487343.patch.96a96b86a2e5@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/96a96b86a2e5ae32b550591a3592e79c93f63e9b
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mackup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mackup/package.nix b/pkgs/by-name/ma/mackup/package.nix
index 8c7992231855..f7fb8b5095a1 100644
--- a/pkgs/by-name/ma/mackup/package.nix
+++ b/pkgs/by-name/ma/mackup/package.nix
@@ -7,14 +7,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mackup";
-  version = "0.11.3";
+  version = "0.11.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lra";
     repo = "mackup";
     rev = "${finalAttrs.version}";
-    hash = "sha256-RwAvb/uMMuDzogIVq2kKpYf4Zd2UfztjHD9qiMs94NE=";
+    hash = "sha256-VgtHZwORkia52/bB1w/hH38FFpbsgpRFO1/RVLP1U5M=";
   };
 
   postPatch = ''
