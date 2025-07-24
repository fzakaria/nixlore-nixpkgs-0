From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vim: 9.1.1475 -> 9.1.1566
Date: Thu, 24 Jul 2025 07:55:59 +0000
Message-ID: <427991.patch.d83829ec0ced@nixpkgs.nixlore.dev>
In-Reply-To: <427991@nixpkgs.nixlore.dev>
References: <427991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427991/commits/d83829ec0cedcd50a73d626556e0fd046fb458c6
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-53905 and CVE-2025-53906.
https://github.com/vim/vim/security/advisories/GHSA-74v4-f3x9-ppvr
https://github.com/vim/vim/security/advisories/GHSA-r2fw-9cw4-mj86

(cherry picked from commit 0d3a5cac50cb67e0e46c09f701453f503c59e372)
---
 pkgs/applications/editors/vim/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index b2cfd2db9fd1..61ff8b7d877f 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -1,6 +1,6 @@
 { lib, fetchFromGitHub }:
 rec {
-  version = "9.1.1475";
+  version = "9.1.1566";
 
   outputs = [
     "out"
@@ -11,7 +11,7 @@ rec {
     owner = "vim";
     repo = "vim";
     rev = "v${version}";
-    hash = "sha256-KKUzS0dS9K/jlfP+igyLX1Fwjb7Y5ZAzGLjqHvkA3bs=";
+    hash = "sha256-/hzyjFGjl8Wu9tHtFgnnHtGbcJ5AIjCMUNCScrdIgwU=";
   };
 
   enableParallelBuilding = true;
