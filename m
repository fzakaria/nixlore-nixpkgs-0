From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.snapcast: 2.3.7 -> 2.3.8
Date: Mon, 11 May 2026 03:51:50 +0000
Message-ID: <518918.patch.bc54d92a72be@nixpkgs.nixlore.dev>
In-Reply-To: <518918@nixpkgs.nixlore.dev>
References: <518918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518918/commits/bc54d92a72be10c76d17278e05ef7d33e5be103b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/snapcast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/snapcast/default.nix b/pkgs/development/python-modules/snapcast/default.nix
index 79558ce4a65c..baac448c26d6 100644
--- a/pkgs/development/python-modules/snapcast/default.nix
+++ b/pkgs/development/python-modules/snapcast/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "snapcast";
-  version = "2.3.7";
+  version = "2.3.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "happyleavesaoc";
     repo = "python-snapcast";
     tag = version;
-    hash = "sha256-k6U13vkeOAip94hcEjssFgvMnhpOXG87E0R2Zu1YyY4=";
+    hash = "sha256-AWGpKtkki5I7VkKSSOBKUss2ULzOKVuKP/8mrU3VmqI=";
   };
 
   nativeBuildInputs = [ setuptools ];
