From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcore: 2.3.3 -> 2.3.10
Date: Sun, 29 Nov 2026 21:18:30 +0000
Message-ID: <595229.patch.f43e08b0bbf6@nixpkgs.nixlore.dev>
In-Reply-To: <595229@nixpkgs.nixlore.dev>
References: <595229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595229/commits/f43e08b0bbf63eb535947e569dd00c0fb4c70500
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index 98ca45cd4b98..4550e2918a4d 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastcore";
-  version = "2.3.3";
+  version = "2.3.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastcore";
     tag = finalAttrs.version;
-    hash = "sha256-JBMtf3NHtQ8AEL0JViq2/ytvaVbuWLPG3KvwqPUDgt4=";
+    hash = "sha256-Gj9/gQIjbQtwNojfscjoKOYFRySkEAuADLJvP+iYX18=";
   };
 
   build-system = [ setuptools ];
