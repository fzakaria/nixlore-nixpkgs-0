From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python311: 3.11.13 -> 3.11.14
Date: Sat, 18 Oct 2025 11:14:40 +0000
Message-ID: <453195.patch.9e79703f15f8@nixpkgs.nixlore.dev>
In-Reply-To: <453195@nixpkgs.nixlore.dev>
References: <453195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453195/commits/9e79703f15f806a9e8cfa64f5fb2eae534860605
X-GitHub-Login: jprudent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/release/3.11.14/whatsnew/changelog.html
(cherry picked from commit e4bf3d797627d8778cdefb49c6a2b9a3eba65b20)
---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 6d62a98d4ed8..9cf42b62f5dc 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -60,10 +60,10 @@
       sourceVersion = {
         major = "3";
         minor = "11";
-        patch = "13";
+        patch = "14";
         suffix = "";
       };
-      hash = "sha256-j7X5+8dgn6giyzFUmIRXXbf9llfL/7iVELXXl1ljqDo=";
+      hash = "sha256-jT7Y7FyIwclfXlWGEqclRQ0kUoE92tXlj9saU7Egm3g=";
       inherit passthruFun;
     };
 
