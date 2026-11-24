From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.looptime: 0.7 -> 0.9
Date: Tue, 24 Nov 2026 07:31:52 +0000
Message-ID: <592457.patch.9d0326e65b42@nixpkgs.nixlore.dev>
In-Reply-To: <592457@nixpkgs.nixlore.dev>
References: <592457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592457/commits/9d0326e65b422932940d59f1261b09c1e3f512ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/looptime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/looptime/default.nix b/pkgs/development/python-modules/looptime/default.nix
index 1a7a64dc3fa9..11b56f1b7229 100644
--- a/pkgs/development/python-modules/looptime/default.nix
+++ b/pkgs/development/python-modules/looptime/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "looptime";
-  version = "0.7";
+  version = "0.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nolar";
     repo = "looptime";
     tag = finalAttrs.version;
-    hash = "sha256-nQNGE/o5QNAw4OSs+O5oWiq+JX+ShV6njOHkn1IlvtE=";
+    hash = "sha256-fhqf7S+wjai9ZwYr88TbWXOxudw5MavhpKB+azwIxUA=";
   };
 
   build-system = [
