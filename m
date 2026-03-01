From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.automx2: 2026.0 -> 2026.1
Date: Sun, 01 Mar 2026 00:04:29 +0000
Message-ID: <495360.patch.22b3de5c2b9e@nixpkgs.nixlore.dev>
In-Reply-To: <495360@nixpkgs.nixlore.dev>
References: <495360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495360/commits/22b3de5c2b9efbfc16c26254b5c422939a7366ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/automx2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/automx2/default.nix b/pkgs/development/python-modules/automx2/default.nix
index 93c3bc36b659..62c971663562 100644
--- a/pkgs/development/python-modules/automx2/default.nix
+++ b/pkgs/development/python-modules/automx2/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "automx2";
-  version = "2026.0";
+  version = "2026.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rseichter";
     repo = "automx2";
     tag = version;
-    hash = "sha256-7tMcX4BZ6yxlYGy2/3Ffr0X7xtPgcC9YtKcoz1i32sM=";
+    hash = "sha256-i4t1JtzUbYbUFkEuPUNk8iBCCBYKK6Nv0b73jnqkLQU=";
   };
 
   build-system = [ setuptools ];
