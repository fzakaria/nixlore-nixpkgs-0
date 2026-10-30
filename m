From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireplumber: 0.5.18 -> 0.5.19
Date: Fri, 30 Oct 2026 14:00:25 +0000
Message-ID: <580992.patch.8bc1c717fe84@nixpkgs.nixlore.dev>
In-Reply-To: <580992@nixpkgs.nixlore.dev>
References: <580992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580992/commits/8bc1c717fe843282e2a549ae1b11759bb7350e1c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/pipewire/wireplumber/-/compare/0.5.18...0.5.19
---
 pkgs/by-name/wi/wireplumber/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wireplumber/package.nix b/pkgs/by-name/wi/wireplumber/package.nix
index e358aa4cd895..932cc6ae6236 100644
--- a/pkgs/by-name/wi/wireplumber/package.nix
+++ b/pkgs/by-name/wi/wireplumber/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wireplumber";
-  version = "0.5.18";
+  version = "0.5.19";
 
   outputs = [
     "out"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pipewire";
     repo = "wireplumber";
     tag = finalAttrs.version;
-    hash = "sha256-VIa11ynYJsr4zqZ7XogPin4Ks0oEDltCjo51aWVMH8c=";
+    hash = "sha256-M+cgWxuokT9xy5A6M8r/zbFb8AutOBuWY7CNBqS24vU=";
   };
 
   strictDeps = true;
