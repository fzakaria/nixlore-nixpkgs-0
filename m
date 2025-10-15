From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] python312Packages.langchain-tests: 0.3.21 -> 0.3.22
Date: Wed, 15 Oct 2025 18:28:41 +0000
Message-ID: <452333.patch.a25b12572325@nixpkgs.nixlore.dev>
In-Reply-To: <452333@nixpkgs.nixlore.dev>
References: <452333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452333/commits/a25b12572325ed286867cb61cc0fdaf0372cc6f0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-tests/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-tests/default.nix b/pkgs/development/python-modules/langchain-tests/default.nix
index b6de0323de2c..de2c7a18ed79 100644
--- a/pkgs/development/python-modules/langchain-tests/default.nix
+++ b/pkgs/development/python-modules/langchain-tests/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-tests";
-  version = "0.3.21";
+  version = "0.3.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-tests==${version}";
-    hash = "sha256-CufnUFhYTENuq4/32u0w3UZb7TdZxEpshyQqLH6NEZo=";
+    hash = "sha256-YgdaSnLyf+p8+mdRCFBk5Ec99B77RMfXI7fIhCBPUxk=";
   };
 
   sourceRoot = "${src.name}/libs/standard-tests";
