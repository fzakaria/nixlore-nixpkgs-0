From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commitizen: 4.19.3 -> 4.19.4
Date: Sun, 22 Nov 2026 22:32:51 +0000
Message-ID: <591887.patch.ab910048567f@nixpkgs.nixlore.dev>
In-Reply-To: <591887@nixpkgs.nixlore.dev>
References: <591887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591887/commits/ab910048567f1d5b1e09ed9c407a42dd92fc526d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commitizen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/commitizen/package.nix b/pkgs/by-name/co/commitizen/package.nix
index 4d49159a650a..8d5180c74875 100644
--- a/pkgs/by-name/co/commitizen/package.nix
+++ b/pkgs/by-name/co/commitizen/package.nix
@@ -12,14 +12,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "commitizen";
-  version = "4.19.3";
+  version = "4.19.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "commitizen-tools";
     repo = "commitizen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ab94id1in6CPturJgqzUO6RTlvcKoL5bLxKrxqI2LKg=";
+    hash = "sha256-8s9Z88zUdcrJttryfy1JsTwkd5PhWDcbgsZnKCQL4ok=";
   };
 
   postPatch = ''
