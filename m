From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libyaml: 0.2.5 -> 0.2.6
Date: Sat, 21 Nov 2026 08:01:58 +0000
Message-ID: <591200.patch.597497d49952@nixpkgs.nixlore.dev>
In-Reply-To: <591200@nixpkgs.nixlore.dev>
References: <591200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591200/commits/597497d4995283037d44631cf6b73cb685b263c3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b8ae957e054956cd26e57c045257feb0e7bcb6e4)
---
 pkgs/by-name/li/libyaml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libyaml/package.nix b/pkgs/by-name/li/libyaml/package.nix
index 383201dad3af..e35177c5caa0 100644
--- a/pkgs/by-name/li/libyaml/package.nix
+++ b/pkgs/by-name/li/libyaml/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libyaml";
-  version = "0.2.5";
+  version = "0.2.6";
 
   src = fetchFromGitHub {
     owner = "yaml";
     repo = "libyaml";
     rev = finalAttrs.version;
-    sha256 = "18zsnsxc53pans4a01cs4401a2cjk3qi098hi440pj4zijifgcsb";
+    sha256 = "sha256-XhjyTxPoGiPcUdE1xATaLExSGx0/hzqhA7XxPqEIBi4=";
   };
 
   outputs = [
