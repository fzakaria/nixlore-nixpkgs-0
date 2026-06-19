From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.markdown-it-py: 4.0.0 -> 4.2.0
Date: Fri, 19 Jun 2026 11:28:13 +0000
Message-ID: <533270.patch.07c5e6c1a547@nixpkgs.nixlore.dev>
In-Reply-To: <533270@nixpkgs.nixlore.dev>
References: <533270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533270/commits/07c5e6c1a5473fc4ed3ae0bb3403e47c599c6d80
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/markdown-it-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
index 4fbe2e0380ce..58f911fe0700 100644
--- a/pkgs/development/python-modules/markdown-it-py/default.nix
+++ b/pkgs/development/python-modules/markdown-it-py/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "markdown-it-py";
-  version = "4.0.0";
+  version = "4.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "executablebooks";
     repo = "markdown-it-py";
     tag = "v${version}";
-    hash = "sha256-92J9cMit2zwyjoE8G1YpwDxj+wiApQW2eUHxUOUt3as=";
+    hash = "sha256-S3xDPvnGqawsxAUcrMF/3a4jds6i+zfPLMpyvduaDpE=";
   };
 
   # fix downstrem usage of markdown-it-py[linkify]
