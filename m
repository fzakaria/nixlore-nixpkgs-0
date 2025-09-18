From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-markdown-math: fix Markdown dependency
Date: Thu, 18 Sep 2025 12:27:40 +0000
Message-ID: <444017.patch.5d12f3185cd2@nixpkgs.nixlore.dev>
In-Reply-To: <444017@nixpkgs.nixlore.dev>
References: <444017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444017/commits/5d12f3185cd2693f18442bbdc01f808062d58de4
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python-markdown-math/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-markdown-math/default.nix b/pkgs/development/python-modules/python-markdown-math/default.nix
index 508229050afe..a5f42e85901f 100644
--- a/pkgs/development/python-modules/python-markdown-math/default.nix
+++ b/pkgs/development/python-modules/python-markdown-math/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  nativeCheckInputs = [ markdown ];
+  dependencies = [ markdown ];
 
   meta = {
     description = "Math extension for Python-Markdown";
