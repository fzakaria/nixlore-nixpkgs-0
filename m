From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bambi: 0.21.0 -> 0.22.0
Date: Wed, 02 Dec 2026 14:29:49 +0000
Message-ID: <596630.patch.c41d8514ff50@nixpkgs.nixlore.dev>
In-Reply-To: <596630@nixpkgs.nixlore.dev>
References: <596630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596630/commits/c41d8514ff50ebf6af0fbcb8fa1cd14fabe6f875
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bambi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bambi/default.nix b/pkgs/development/python-modules/bambi/default.nix
index 7cb23f02ab71..3ff95e37be46 100644
--- a/pkgs/development/python-modules/bambi/default.nix
+++ b/pkgs/development/python-modules/bambi/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bambi";
-  version = "0.21.0";
+  version = "0.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bambinos";
     repo = "bambi";
     tag = finalAttrs.version;
-    hash = "sha256-1+NtsjGjVJLVqKD84IqpOoS2btON3hpHM2YI/pqmEN8=";
+    hash = "sha256-nCgJZNCvmIqBoRrZdZYMXp8NsUN8QPuVVSl8cWdU0rg=";
   };
 
   build-system = [
