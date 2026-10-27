From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlabform: 6.2.4 -> 6.3.1
Date: Tue, 27 Oct 2026 18:13:58 +0000
Message-ID: <579741.patch.ad6c998b9761@nixpkgs.nixlore.dev>
In-Reply-To: <579741@nixpkgs.nixlore.dev>
References: <579741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579741/commits/ad6c998b97618b5d7ac32da120a707adbb544ca5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlabform/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitlabform/package.nix b/pkgs/by-name/gi/gitlabform/package.nix
index 8d515275ab01..c2ae994db540 100644
--- a/pkgs/by-name/gi/gitlabform/package.nix
+++ b/pkgs/by-name/gi/gitlabform/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gitlabform";
-  version = "6.2.4";
+  version = "6.3.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "gitlabform";
     repo = "gitlabform";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dld97rLe5ADkYAuAIGFsDs12ffs+bxj23EZkgnW3TzM=";
+    hash = "sha256-ctVtCcoNLTqw0GIl+mA7ER2H6lhWb9cXWPcFyonYKbs=";
   };
 
   postPatch = ''
