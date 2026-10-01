From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ollama: 0.6.2 -> 0.6.3
Date: Thu, 01 Oct 2026 22:33:29 +0000
Message-ID: <569212.patch.277dccf8f7b2@nixpkgs.nixlore.dev>
In-Reply-To: <569212@nixpkgs.nixlore.dev>
References: <569212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569212/commits/277dccf8f7b2f5733bae50233afcf102360bffb7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ollama/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ollama/default.nix b/pkgs/development/python-modules/ollama/default.nix
index 044f93b2cc75..5e0857d8c92f 100644
--- a/pkgs/development/python-modules/ollama/default.nix
+++ b/pkgs/development/python-modules/ollama/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "ollama";
-  version = "0.6.2";
+  version = "0.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ollama";
     repo = "ollama-python";
     tag = "v${version}";
-    hash = "sha256-kPFimI9h8BL3qQ+puZy70AYnX3zpbZ2nV5revmYPjIY=";
+    hash = "sha256-aRpLVBgdEX8JDrKQJ63MklmEm+7H9iJsoT6okFL3gZU=";
   };
 
   pythonRelaxDeps = [ "httpx" ];
