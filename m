From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.docling-jobkit: fix build
Date: Sun, 24 Aug 2025 17:35:58 +0000
Message-ID: <436526.patch.557ff730dd54@nixpkgs.nixlore.dev>
In-Reply-To: <436526@nixpkgs.nixlore.dev>
References: <436526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436526/commits/557ff730dd5431eb1b2825c081b67ff74cf6617c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling-jobkit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/docling-jobkit/default.nix b/pkgs/development/python-modules/docling-jobkit/default.nix
index 43bc73a5c1fe..423c92b124e4 100644
--- a/pkgs/development/python-modules/docling-jobkit/default.nix
+++ b/pkgs/development/python-modules/docling-jobkit/default.nix
@@ -76,6 +76,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "boto3"
+    "pandas"
     "pyarrow"
   ];
 
