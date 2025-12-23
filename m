From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optimum: 2.1.0 -> 2.3.0
Date: Tue, 23 Dec 2025 09:28:07 +0000
Message-ID: <473532.patch.11eedd5c3722@nixpkgs.nixlore.dev>
In-Reply-To: <473532@nixpkgs.nixlore.dev>
References: <473532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473532/commits/11eedd5c3722bde7c0a48b1701b0fcce06eb4a7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optimum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/optimum/default.nix b/pkgs/development/python-modules/optimum/default.nix
index 8a884f4dfef4..fcb417a251af 100644
--- a/pkgs/development/python-modules/optimum/default.nix
+++ b/pkgs/development/python-modules/optimum/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "optimum";
-  version = "2.1.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "optimum";
     tag = "v${version}";
-    hash = "sha256-nA73afFr9wqJWmobBw5hOIjRvQ6I8QvVZoRJnYnXzUc=";
+    hash = "sha256-NBMo0oTKRVkYZMJ0lfDiLiehMjvlthrQbmFHfX8fFJY=";
   };
 
   build-system = [ setuptools ];
