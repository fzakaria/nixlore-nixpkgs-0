From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] above: 2.8.1 -> ivid
Date: Tue, 05 May 2026 16:48:33 +0000
Message-ID: <516942.patch.332addfc83bf@nixpkgs.nixlore.dev>
In-Reply-To: <516942@nixpkgs.nixlore.dev>
References: <516942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516942/commits/332addfc83bfcecfa8977ce663544b51292c528c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/above/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ab/above/package.nix b/pkgs/by-name/ab/above/package.nix
index 1a5d95995d58..3a76d3298d0c 100644
--- a/pkgs/by-name/ab/above/package.nix
+++ b/pkgs/by-name/ab/above/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "above";
-  version = "2.8.1";
+  version = "ivid";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "caster0x00";
     repo = "Above";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wyXWGfthzJeHZoJe4OKe9k2BIwLae/aOUtiJpT4SfHw=";
+    hash = "sha256-UWE8QEfy+gc3gXd1HqiF4OpMJRXSxRP4dspK3gfztxc=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
