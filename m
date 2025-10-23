From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/31] python3Packages.instructor: fix github tag expression
Date: Thu, 23 Oct 2025 21:29:57 +0000
Message-ID: <455030.patch.9fe8f07c723f@nixpkgs.nixlore.dev>
In-Reply-To: <455030@nixpkgs.nixlore.dev>
References: <455030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455030/commits/9fe8f07c723fdf28997b9a22a05ec80ab68c4971
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/instructor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/instructor/default.nix b/pkgs/development/python-modules/instructor/default.nix
index 959449e53e76..d419801f315e 100644
--- a/pkgs/development/python-modules/instructor/default.nix
+++ b/pkgs/development/python-modules/instructor/default.nix
@@ -33,13 +33,13 @@
 
 buildPythonPackage rec {
   pname = "instructor";
-  version = "1.10.0";
+  version = "1.11.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jxnl";
     repo = "instructor";
-    tag = version;
+    tag = "v${version}";
     hash = "sha256-vknPfRHyLoLo2838p/fbjrqyaBORZzLp9+fN98yVDz0=";
   };
 
