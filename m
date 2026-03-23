From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tstr: 0.4.0.post1 -> 0.4.1
Date: Mon, 23 Mar 2026 07:13:33 +0000
Message-ID: <502448.patch.e12a3d936fa5@nixpkgs.nixlore.dev>
In-Reply-To: <502448@nixpkgs.nixlore.dev>
References: <502448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502448/commits/e12a3d936fa5909f3b417248df1f9a638f1d4724
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tstr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tstr/default.nix b/pkgs/development/python-modules/tstr/default.nix
index f68eb29a87af..cf1a3e78221e 100644
--- a/pkgs/development/python-modules/tstr/default.nix
+++ b/pkgs/development/python-modules/tstr/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tstr";
-  version = "0.4.0.post1";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ilotoki0804";
     repo = "tstr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0IWisLpgJETGCBk1cqOnmlf1yvpNUajEiY+Qn2gxH0w=";
+    hash = "sha256-vQ+PNbcrBRSskQDRwD++135SEIzbYKHDcy87Qj2oMNg=";
   };
 
   build-system = [ hatchling ];
