From: "Miguel Landaeta" <miguel@miguel.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mruby: 3.3.0 -> 3.4.0
Date: Thu, 19 Mar 2026 21:44:17 +0000
Message-ID: <501432.patch.a448dadb9d73@nixpkgs.nixlore.dev>
In-Reply-To: <501432@nixpkgs.nixlore.dev>
References: <501432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501432/commits/a448dadb9d737d9deabe91788ad900685b01ef07
X-GitHub-Login: nomadium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mruby/mruby/compare/3.3.0...3.4.0
---
 pkgs/by-name/mr/mruby/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mr/mruby/package.nix b/pkgs/by-name/mr/mruby/package.nix
index cce569c26c9c..7c025550eb24 100644
--- a/pkgs/by-name/mr/mruby/package.nix
+++ b/pkgs/by-name/mr/mruby/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mruby";
-  version = "3.3.0";
+  version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "mruby";
     repo = "mruby";
     rev = finalAttrs.version;
-    sha256 = "sha256-rCoEC1ioX6bOocPoPi+Lsn4PM8gY0DjKja1/MJvJ1n8=";
+    sha256 = "sha256-PfiOcp65nnlLRFObdi43dII5MC4rYLO8oVw+3uEbIMg=";
   };
 
   patches = [
