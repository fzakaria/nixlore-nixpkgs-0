From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cohere: 7.0.4 -> 7.0.5
Date: Sun, 12 Jul 2026 17:54:12 +0000
Message-ID: <541126.patch.84e087f4ee6c@nixpkgs.nixlore.dev>
In-Reply-To: <541126@nixpkgs.nixlore.dev>
References: <541126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541126/commits/84e087f4ee6cf7eea5db90620f0f8889bdb26aec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cohere/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cohere/default.nix b/pkgs/development/python-modules/cohere/default.nix
index 0c4888a71c6f..1faa4e46a807 100644
--- a/pkgs/development/python-modules/cohere/default.nix
+++ b/pkgs/development/python-modules/cohere/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "cohere";
-  version = "7.0.4";
+  version = "7.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cohere-ai";
     repo = "cohere-python";
     tag = version;
-    hash = "sha256-iFqzWuWOKbJcvmGFEI0jt0fkBlZHlzmzZXZO7tIn638=";
+    hash = "sha256-RN0WUDkRhcLPPbKub5sMoc3pEl5LjyI++aG01gebg5o=";
   };
 
   build-system = [ poetry-core ];
