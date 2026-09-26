From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mons: fix version, switch to hash
Date: Sat, 26 Sep 2026 23:47:43 +0000
Message-ID: <567281.patch.5b1ba3ec4584@nixpkgs.nixlore.dev>
In-Reply-To: <567281@nixpkgs.nixlore.dev>
References: <567281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567281/commits/5b1ba3ec458407164050f8fa2615ebf83ab70a34
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mons/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mons/package.nix b/pkgs/by-name/mo/mons/package.nix
index 47f846b37559..95242ef5e4cd 100644
--- a/pkgs/by-name/mo/mons/package.nix
+++ b/pkgs/by-name/mo/mons/package.nix
@@ -13,13 +13,13 @@
 
 resholve.mkDerivation {
   pname = "mons";
-  version = "unstable-2020-03-20";
+  version = "0.8.2-unstable-2020-03-20";
 
   src = fetchFromGitHub {
     owner = "Ventto";
     repo = "mons";
     rev = "375bbba3aa700c8b3b33645a7fb70605c8b0ff0c";
-    sha256 = "19r5y721yrxhd9jp99s29jjvm0p87vl6xfjlcj38bljq903f21cl";
+    hash = "sha256-lAXhBkhY0oWGZFS6bug+6IK6pUxCp3RlarBnH8TxJac=";
     fetchSubmodules = true;
   };
 
