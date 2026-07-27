From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bootil: fix version
Date: Mon, 27 Jul 2026 23:14:13 +0000
Message-ID: <546476.patch.7f5cae5b7dee@nixpkgs.nixlore.dev>
In-Reply-To: <546476@nixpkgs.nixlore.dev>
References: <546476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546476/commits/7f5cae5b7dee30f66d4ccc83f962afaf13b773a0
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootil/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bootil/package.nix b/pkgs/by-name/bo/bootil/package.nix
index c2477d72e672..c6ce5258dd54 100644
--- a/pkgs/by-name/bo/bootil/package.nix
+++ b/pkgs/by-name/bo/bootil/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "bootil";
-  version = "unstable-2019-11-18";
+  version = "0-unstable-2019-11-18";
 
   src = fetchFromGitHub {
     owner = "garrynewman";
