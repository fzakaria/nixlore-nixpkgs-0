From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uiprotect: 25.0.0 -> 25.8.1
Date: Wed, 25 Nov 2026 04:51:11 +0000
Message-ID: <592820.patch.54eba27479b6@nixpkgs.nixlore.dev>
In-Reply-To: <592820@nixpkgs.nixlore.dev>
References: <592820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592820/commits/54eba27479b6f094f3e46a91780df3eca72385b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uiprotect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uiprotect/default.nix b/pkgs/development/python-modules/uiprotect/default.nix
index 413a2f5a4db8..52c1e811f1dc 100644
--- a/pkgs/development/python-modules/uiprotect/default.nix
+++ b/pkgs/development/python-modules/uiprotect/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uiprotect";
-  version = "25.0.0";
+  version = "25.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "uilibs";
     repo = "uiprotect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2WRAVqhkAw5uX+icjT9fOD0hFe/zEjomk7qZmdXiKDY=";
+    hash = "sha256-aaAjHkUHXpS5Rg1d1BDnh3ZJ99jZuFks5brv8kMRf+k=";
   };
 
   build-system = [ poetry-core ];
