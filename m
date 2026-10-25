From: =?utf-8?q?Jakub_Oko=C5=84ski?= <jakub@okonski.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rgp: 2.7 -> 2.7.1
Date: Sun, 25 Oct 2026 09:27:41 +0000
Message-ID: <578711.patch.2111f865b024@nixpkgs.nixlore.dev>
In-Reply-To: <578711@nixpkgs.nixlore.dev>
References: <578711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578711/commits/2111f865b024a3755305b6ee0732125a188473f0
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rg/rgp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rg/rgp/package.nix b/pkgs/by-name/rg/rgp/package.nix
index fd7b3f30d68c..1c1a941735ec 100644
--- a/pkgs/by-name/rg/rgp/package.nix
+++ b/pkgs/by-name/rg/rgp/package.nix
@@ -29,15 +29,15 @@
 }:
 
 let
-  buildNum = "2026-05-28-1806";
+  buildNum = "2026-10-02-1872";
 in
 stdenv.mkDerivation {
   pname = "rgp";
-  version = "2.7";
+  version = "2.7.1";
 
   src = fetchurl {
     url = "https://gpuopen.com/download/RadeonDeveloperToolSuite-${buildNum}.tgz";
-    hash = "sha256-hMUAo72JVfDEv8Rp0/0YZDXX7p8ioVH40WtK/PQnRb8=";
+    hash = "sha256-FJZH18yvBPYzBlYIlp9MRCUOFeXth0RZeax4zsP58C0=";
   };
 
   nativeBuildInputs = [
