From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xss-lock: fix version
Date: Tue, 28 Jul 2026 00:56:04 +0000
Message-ID: <546507.patch.d52c5d59fc3a@nixpkgs.nixlore.dev>
In-Reply-To: <546507@nixpkgs.nixlore.dev>
References: <546507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546507/commits/d52c5d59fc3a375caa205fc40f7febd085d6c20c
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xss-lock/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xs/xss-lock/package.nix b/pkgs/by-name/xs/xss-lock/package.nix
index d01902021757..8b40b1fc105c 100644
--- a/pkgs/by-name/xs/xss-lock/package.nix
+++ b/pkgs/by-name/xs/xss-lock/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation {
   pname = "xss-lock";
-  version = "unstable-2018-05-31";
+  version = "0.3.0-unstable-2018-05-31";
 
   src = fetchFromGitHub {
     owner = "xdbob";
