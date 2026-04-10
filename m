From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xxh: 0.8.14 -> 0.8.16
Date: Fri, 10 Apr 2026 20:23:06 +0000
Message-ID: <508745.patch.ee9322ed6aff@nixpkgs.nixlore.dev>
In-Reply-To: <508745@nixpkgs.nixlore.dev>
References: <508745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508745/commits/ee9322ed6affcb0c50792a22ab7e4d0e0ebaa8f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xx/xxh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xx/xxh/package.nix b/pkgs/by-name/xx/xxh/package.nix
index 466b14ab2dac..bcb03a7938ef 100644
--- a/pkgs/by-name/xx/xxh/package.nix
+++ b/pkgs/by-name/xx/xxh/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "xxh";
-  version = "0.8.14";
+  version = "0.8.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xxh";
     repo = "xxh";
     tag = finalAttrs.version;
-    hash = "sha256-Y1yTn0lZemQgWsW9wlW+aNndyTXGo46PCbCl0TGYspQ=";
+    hash = "sha256-9kFstE0XNkj026NHhxGM+Ccm8GT7Tr7p4oY4O89zWCU=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
