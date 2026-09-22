From: =?utf-8?q?Richard_Tich=C3=BD?= <richard@tichy.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netbsd.*: 9.2 -> 9.5
Date: Tue, 22 Sep 2026 00:58:55 +0000
Message-ID: <565687.patch.be0d387a191b@nixpkgs.nixlore.dev>
In-Reply-To: <565687@nixpkgs.nixlore.dev>
References: <565687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565687/commits/be0d387a191bf3dd6a67d59880179f72a27ca0b5
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NetBSD 9.5 is the latest and also the final release from netbsd-9 stable
branch. We should probably do a follow up and upgrade to a newer branch
(netbsd-10 or netbsd-11).

- https://netbsd.org/releases/formal-9/NetBSD-9.5.html
---
 pkgs/os-specific/bsd/netbsd/default.nix     | 2 +-
 pkgs/os-specific/bsd/netbsd/pkgs/source.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index 992cab85cfc3..a11de4bbc1ea 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -21,7 +21,7 @@ makeScopeWithSplicing' {
       directory = ./pkgs;
     }
     // {
-      version = "9.2";
+      version = "9.5";
 
       defaultMakeFlags = [
         "MKSOFTFLOAT=${
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/source.nix b/pkgs/os-specific/bsd/netbsd/pkgs/source.nix
index 47f200090ca4..785e9fe8ab69 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/source.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/source.nix
@@ -8,5 +8,5 @@ fetchcvs {
   cvsRoot = ":pserver:anoncvs@anoncvs.NetBSD.org:/cvsroot";
   module = "src";
   tag = "netbsd-${lib.replaceStrings [ "." ] [ "-" ] version}-RELEASE";
-  hash = "sha256-+onT/ajWayaKALucaZBqoiEkvBBI400Fs2OCtMf/bYU=";
+  hash = "sha256-oI2rXIec+YEq+8WZ0Ccd8zIto7Y4+CH7Ee5vC30vSng=";
 }
