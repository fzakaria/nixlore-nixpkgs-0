From: "Mario Liguori" <76066109+archer-65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbw: 1.14.1 -> 1.15.0
Date: Wed, 31 Dec 2025 12:52:23 +0000
Message-ID: <475592.patch.cf6b45767553@nixpkgs.nixlore.dev>
In-Reply-To: <475592@nixpkgs.nixlore.dev>
References: <475592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475592/commits/cf6b4576755330d1d577d4c47deedaf113bc8a7f
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rb/rbw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
index 4028ed210d5a..12a1ad92e18b 100644
--- a/pkgs/by-name/rb/rbw/package.nix
+++ b/pkgs/by-name/rb/rbw/package.nix
@@ -21,14 +21,14 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "rbw";
-  version = "1.14.1";
+  version = "1.15.0";
 
   src = fetchzip {
     url = "https://git.tozt.net/rbw/snapshot/rbw-${version}.tar.gz";
-    hash = "sha256-4wNDDMaz9zjNYahOZXARDbNdGKl0kS0pF3qQuM7fK4s=";
+    hash = "sha256-N/s1flB+s2HwEeLsf7YlJG+5TJgP8Wu7PHNPWmVfpIo=";
   };
 
-  cargoHash = "sha256-H1DSP3Kyklv8ncn7zDP0njDlwB8Qh+h7mqWRAJcpWrE=";
+  cargoHash = "sha256-N4IxnAXDvD+vp3LUB9CKYM+1C5i1Flihk+Pfb2c5IWY=";
 
   nativeBuildInputs = [
     installShellFiles
