From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.groq: add sarahec as maintainer
Date: Mon, 21 Jul 2025 15:01:27 +0000
Message-ID: <427171.patch.ce00e3cb7f51@nixpkgs.nixlore.dev>
In-Reply-To: <427171@nixpkgs.nixlore.dev>
References: <427171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427171/commits/ce00e3cb7f518a8c09a6a2582f1e0d1470aee232
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/groq/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/groq/default.nix b/pkgs/development/python-modules/groq/default.nix
index 815a010cdd8f..3ec7c21fd9cd 100644
--- a/pkgs/development/python-modules/groq/default.nix
+++ b/pkgs/development/python-modules/groq/default.nix
@@ -66,6 +66,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/groq/groq-python";
     changelog = "https://github.com/groq/groq-python/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
+    maintainers = with lib.maintainers; [
+      fab
+      sarahec
+    ];
   };
 }
