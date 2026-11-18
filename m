From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwneye: 1.3.2 -> 1.4.0
Date: Wed, 18 Nov 2026 07:04:52 +0000
Message-ID: <589779.patch.a9728b99414f@nixpkgs.nixlore.dev>
In-Reply-To: <589779@nixpkgs.nixlore.dev>
References: <589779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589779/commits/a9728b99414f853df9abd95bc8cc6c002d945c36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pw/pwneye/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pw/pwneye/package.nix b/pkgs/by-name/pw/pwneye/package.nix
index 651bfa304c28..942afdfbc954 100644
--- a/pkgs/by-name/pw/pwneye/package.nix
+++ b/pkgs/by-name/pw/pwneye/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pwneye";
-  version = "1.3.2";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Hackerest";
     repo = "pwneye";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CF0A4o+J7KQByoWNRbl2OGh4saqKAf6jJCGgtVQ3y6o=";
+    hash = "sha256-4IDilhe4y7PipnuwqtiWKqyE5mW9IyzaeL07I778ExU=";
   };
 
   pythonRelaxDeps = true;
