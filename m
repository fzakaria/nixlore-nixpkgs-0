From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] interactive-html-bom: 2.11.2 -> 2.12.0
Date: Mon, 14 Sep 2026 06:07:05 +0000
Message-ID: <563100.patch.3c004998f367@nixpkgs.nixlore.dev>
In-Reply-To: <563100@nixpkgs.nixlore.dev>
References: <563100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563100/commits/3c004998f3676a17c3805c592a70a9cfab0da497
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/interactive-html-bom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/interactive-html-bom/package.nix b/pkgs/by-name/in/interactive-html-bom/package.nix
index daa92fd895b1..bc731e96a825 100644
--- a/pkgs/by-name/in/interactive-html-bom/package.nix
+++ b/pkgs/by-name/in/interactive-html-bom/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "interactive-html-bom";
-  version = "2.11.2";
+  version = "2.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openscopeproject";
     repo = "InteractiveHtmlBom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MNwQJAibnAAMvsoTWtFiIhM6TGVUs7B2w6sA4ruXFbc=";
+    hash = "sha256-zbT622rDKS4gZ6N+xJEFqoMJdRMi7RBaiMOVAGCTaKQ=";
   };
 
   build-system = [ python3Packages.hatchling ];
