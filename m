From: "Bart Oostveen" <bart.oos.2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copyparty: 1.20.8 -> 1.20.10
Date: Fri, 27 Feb 2026 21:57:51 +0000
Message-ID: <494988.patch.6aaac5e81e55@nixpkgs.nixlore.dev>
In-Reply-To: <494988@nixpkgs.nixlore.dev>
References: <494988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494988/commits/6aaac5e81e556e4e27d13e2f5260876e81798f33
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2fc395ff8a21aa82a59e5188585a9dfa05710a9a)
---
 pkgs/by-name/co/copyparty/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/copyparty/package.nix b/pkgs/by-name/co/copyparty/package.nix
index 1869a7c9a024..f434f8f47849 100644
--- a/pkgs/by-name/co/copyparty/package.nix
+++ b/pkgs/by-name/co/copyparty/package.nix
@@ -71,11 +71,11 @@ in
 
 python3Packages.buildPythonApplication rec {
   pname = "copyparty${nameSuffix}";
-  version = "1.19.23";
+  version = "1.20.10";
 
   src = fetchurl {
     url = "https://github.com/9001/copyparty/releases/download/v${version}/copyparty-${version}.tar.gz";
-    hash = "sha256-LQxdEmyi9LeMQK5NA8rBkVJtmOUHL0rOEhYB0q9A488=";
+    hash = "sha256-plHfKrdo698vQbf/Hh/seIroo0hIziKMGJ8tD1Zsn9k=";
   };
 
   pyproject = true;
