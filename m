From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastgit: 0.0.6 -> 0.1.0
Date: Mon, 20 Jul 2026 13:49:12 +0000
Message-ID: <543859.patch.0155557f13f6@nixpkgs.nixlore.dev>
In-Reply-To: <543859@nixpkgs.nixlore.dev>
References: <543859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543859/commits/0155557f13f6f311e3958263a54a1a4e592e6343
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastgit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastgit/default.nix b/pkgs/development/python-modules/fastgit/default.nix
index 0b98a1ecb573..9ad8d32966fb 100644
--- a/pkgs/development/python-modules/fastgit/default.nix
+++ b/pkgs/development/python-modules/fastgit/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastgit";
-  version = "0.0.6";
+  version = "0.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastgit";
     tag = finalAttrs.version;
-    hash = "sha256-kasTNCeFrqEgska7wQ612c6lyQErnjsulqARo8WN9jA=";
+    hash = "sha256-wwCRC8bJ4QJLtpsUyM0mS6REI8WBXOnxziG/YC7aRr4=";
   };
 
   build-system = [ setuptools ];
