From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python314: 3.14.1 -> 3.14.2
Date: Sat, 06 Dec 2025 13:20:23 +0000
Message-ID: <468416.patch.25d2c625bcd5@nixpkgs.nixlore.dev>
In-Reply-To: <468416@nixpkgs.nixlore.dev>
References: <468416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468416/commits/25d2c625bcd5fa3bef9e79b29c228cec4e5906c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/release/3.14.2/whatsnew/changelog.html
(cherry picked from commit 9dde8c194a5608ff938bb2bcb005e3c6f57e3431)
---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index e46ce4212f89..cd0c0a9ffadb 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -91,10 +91,10 @@
       sourceVersion = {
         major = "3";
         minor = "14";
-        patch = "1";
+        patch = "2";
         suffix = "";
       };
-      hash = "sha256-jfoIsZWdnRWDihwtq3fcjY/0pVOh7QRt+svICVxtQvw=";
+      hash = "sha256-zlQ6uFS8JWthtx6bJ/gx/9G/1gpHnWOfi+f5dXz1c+k=";
       inherit passthruFun;
     };
 
