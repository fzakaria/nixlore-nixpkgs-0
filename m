From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sacremoses: fix license, homepage
Date: Wed, 07 Oct 2026 11:19:29 +0000
Message-ID: <571278.patch.a3838dc24db3@nixpkgs.nixlore.dev>
In-Reply-To: <571278@nixpkgs.nixlore.dev>
References: <571278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571278/commits/a3838dc24db34cfaebfbfb4a3c9e692e136820cc
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/sacremoses/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sacremoses/default.nix b/pkgs/development/python-modules/sacremoses/default.nix
index 98b49fa4cac0..d9e8c72bde07 100644
--- a/pkgs/development/python-modules/sacremoses/default.nix
+++ b/pkgs/development/python-modules/sacremoses/default.nix
@@ -41,10 +41,10 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    homepage = "https://github.com/alvations/sacremoses";
+    homepage = "https://github.com/hplt-project/sacremoses";
     description = "Python port of Moses tokenizer, truecaser and normalizer";
     mainProgram = "sacremoses";
-    license = lib.licenses.lgpl21Plus;
+    license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ pashashocky ];
   };
