From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-big-picture: 1.3.0 -> 1.4.2
Date: Fri, 20 Nov 2026 09:08:57 +0000
Message-ID: <590775.patch.3385f7d39418@nixpkgs.nixlore.dev>
In-Reply-To: <590775@nixpkgs.nixlore.dev>
References: <590775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590775/commits/3385f7d39418a6791474bd3eb09dcccf730fe5a0
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/git-big-picture/git-big-picture/compare/v1.3.0...v1.4.2
---
 pkgs/by-name/gi/git-big-picture/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-big-picture/package.nix b/pkgs/by-name/gi/git-big-picture/package.nix
index 6ddddc4f94ea..e71640ef7374 100644
--- a/pkgs/by-name/gi/git-big-picture/package.nix
+++ b/pkgs/by-name/gi/git-big-picture/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "git-big-picture";
-  version = "1.3.0";
+  version = "1.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "git-big-picture";
     repo = "git-big-picture";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aBwSw7smeRkkXSPY02Cs+jFI1wvgj1JisUny+R8G59E=";
+    hash = "sha256-xK8gh62B8tnPfBW3Tdae9H2CeRhQhTNbAQNfWr0hCaw=";
   };
 
   build-system = with python3Packages; [ setuptools ];
