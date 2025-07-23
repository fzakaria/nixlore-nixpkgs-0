From: "damhiya" <damhiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coqPackages.iris: 4.3.0 -> 4.4.0
Date: Wed, 23 Jul 2025 10:32:54 +0000
Message-ID: <427709.patch.65e9a348ce29@nixpkgs.nixlore.dev>
In-Reply-To: <427709@nixpkgs.nixlore.dev>
References: <427709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427709/commits/65e9a348ce29c2ea8138f101ef3a9c2b1c63df0f
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/iris/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/iris/default.nix b/pkgs/development/coq-modules/iris/default.nix
index c3b1581df8ed..e85c6c53f56a 100644
--- a/pkgs/development/coq-modules/iris/default.nix
+++ b/pkgs/development/coq-modules/iris/default.nix
@@ -17,7 +17,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch coq.coq-version [
-      (case (range "8.19" "9.1") "4.3.0")
+      (case (range "8.19" "9.1") "4.4.0")
       (case (range "8.18" "8.19") "4.2.0")
       (case (range "8.16" "8.18") "4.1.0")
       (case (range "8.13" "8.17") "4.0.0")
@@ -25,6 +25,7 @@ mkCoqDerivation {
       (case (range "8.11" "8.13") "3.4.0")
       (case (range "8.9" "8.10") "3.3.0")
     ] null;
+  release."4.4.0".sha256 = "sha256-zpuaIdH2ScOuZB0Vt1TEHAbsmcT1DyoDsJpftT1M7qw=";
   release."4.3.0".sha256 = "sha256-3qhjiFI+A3I3fD8rFfJL5Hek77wScfn/FNNbDyGqA1k=";
   release."4.2.0".sha256 = "sha256-HuiHIe+5letgr1NN1biZZFq0qlWUbFmoVI7Q91+UIfM=";
   release."4.1.0".sha256 = "sha256-nTZUeZOXiH7HsfGbMKDE7vGrNVCkbMaWxdMWUcTUNlo=";
