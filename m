From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netcat-openbsd: 1.219-1 -> 1.234-1; fix build with gcc15
Date: Fri, 02 Jan 2026 10:28:28 +0000
Message-ID: <476197.patch.6fedb4166e08@nixpkgs.nixlore.dev>
In-Reply-To: <476197@nixpkgs.nixlore.dev>
References: <476197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476197/commits/6fedb4166e0872ba2c1324c3b2c864bfaa2daa7e
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcat-openbsd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netcat-openbsd/package.nix b/pkgs/by-name/ne/netcat-openbsd/package.nix
index 45de1ff7cd25..74a0145d96ce 100644
--- a/pkgs/by-name/ne/netcat-openbsd/package.nix
+++ b/pkgs/by-name/ne/netcat-openbsd/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation rec {
   pname = "netcat-openbsd";
-  version = "1.219-1";
+  version = "1.234-1";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "debian";
     repo = "netcat-openbsd";
-    rev = "refs/tags/debian/${version}";
-    sha256 = "sha256-rN8pl3Qf0T8bXGtVH22tBpGY/EcnbgGm1G8Z2patGbo=";
+    tag = "debian/${version}";
+    hash = "sha256-6pCsBbS2IjXyXgNXURHK3uMRTJ0aXAsu29kc7f479Os=";
   };
 
   strictDeps = true;
