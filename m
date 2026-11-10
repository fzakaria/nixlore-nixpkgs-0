From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlabform: 6.3.1 -> 6.3.2
Date: Tue, 10 Nov 2026 06:42:44 +0000
Message-ID: <585946.patch.2ef3da378c71@nixpkgs.nixlore.dev>
In-Reply-To: <585946@nixpkgs.nixlore.dev>
References: <585946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585946/commits/2ef3da378c71f0ccacd34fe6dd988115bb27a8e5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gitlabform/gitlabform/compare/v6.3.1...v6.3.2

Changelog: https://github.com/gitlabform/gitlabform/releases/tag/v6.3.2
---
 pkgs/by-name/gi/gitlabform/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlabform/package.nix b/pkgs/by-name/gi/gitlabform/package.nix
index 34e855ca4f74..3045d5abeff3 100644
--- a/pkgs/by-name/gi/gitlabform/package.nix
+++ b/pkgs/by-name/gi/gitlabform/package.nix
@@ -8,19 +8,19 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gitlabform";
-  version = "6.3.1";
+  version = "6.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gitlabform";
     repo = "gitlabform";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ctVtCcoNLTqw0GIl+mA7ER2H6lhWb9cXWPcFyonYKbs=";
+    hash = "sha256-0zerTSgJZNESO6SbiryRJz0TyPd5XbE2yTL7BPtxG2k=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'requires = ["hatchling==1.32.4"]' 'requires = ["hatchling"]'
+      --replace-fail 'requires = ["hatchling==1.33.0"]' 'requires = ["hatchling"]'
   '';
 
   build-system = [
