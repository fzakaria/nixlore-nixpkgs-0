From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.automx2: 2025.1.1 -> 2026.0
Date: Fri, 13 Feb 2026 16:33:48 +0000
Message-ID: <490156.patch.9bee97c848bb@nixpkgs.nixlore.dev>
In-Reply-To: <490156@nixpkgs.nixlore.dev>
References: <490156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490156/commits/9bee97c848bb14dd94674752bc9c89482c4dff04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/automx2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/automx2/default.nix b/pkgs/development/python-modules/automx2/default.nix
index 8499760035b8..93c3bc36b659 100644
--- a/pkgs/development/python-modules/automx2/default.nix
+++ b/pkgs/development/python-modules/automx2/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "automx2";
-  version = "2025.1.1";
+  version = "2026.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rseichter";
     repo = "automx2";
     tag = version;
-    hash = "sha256-wsKE1lplFUOi6i12ZMV9Oidc58jyuYawbAxJ4qqcYmg=";
+    hash = "sha256-7tMcX4BZ6yxlYGy2/3Ffr0X7xtPgcC9YtKcoz1i32sM=";
   };
 
   build-system = [ setuptools ];
