From: "Dietrich Daroch" <Dietrich@Daroch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] v4l2loopback: 0.15.1 -> 0.15.3
Date: Thu, 04 Dec 2025 05:36:27 +0000
Message-ID: <467735.patch.8a8e3c006383@nixpkgs.nixlore.dev>
In-Reply-To: <467735@nixpkgs.nixlore.dev>
References: <467735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467735/commits/8a8e3c006383a651083f7020e65afddbdd7681ec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2320bd96f0d96524a5271216b7bbff0817f02df8)
---
 pkgs/os-specific/linux/v4l2loopback/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/v4l2loopback/default.nix b/pkgs/os-specific/linux/v4l2loopback/default.nix
index 5f15dcbaf049..418efb57d438 100644
--- a/pkgs/os-specific/linux/v4l2loopback/default.nix
+++ b/pkgs/os-specific/linux/v4l2loopback/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "v4l2loopback";
-  version = "0.15.1";
+  version = "0.15.3";
 
   src = fetchFromGitHub {
     owner = "umlaeute";
     repo = "v4l2loopback";
     tag = "v${version}";
-    hash = "sha256-uokj0MB6bw4I8q5dVmSO9XMDvh4T7YODBoCCHvEf4v4=";
+    hash = "sha256-KXJgsEJJTr4TG4Ww5HlF42v2F1J+AsHwrllUP1n/7g8=";
   };
 
   hardeningDisable = [
