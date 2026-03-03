From: "Rhea" <bloodstainedqueen@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickemu: add coreutils to path
Date: Tue, 03 Mar 2026 20:47:12 +0000
Message-ID: <496332.patch.7aabe3a1aa31@nixpkgs.nixlore.dev>
In-Reply-To: <496332@nixpkgs.nixlore.dev>
References: <496332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496332/commits/7aabe3a1aa31e4206b81baa17a891215758a3eb6
X-GitHub-Login: lovelymono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickemu/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix
index d73c4bfd38c2..cb1bdfc61070 100644
--- a/pkgs/by-name/qu/quickemu/package.nix
+++ b/pkgs/by-name/qu/quickemu/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   gitUpdater,
   cdrtools,
+  coreutils,
   curl,
   gawk,
   mesa-demos,
@@ -32,6 +33,7 @@
 let
   runtimePaths = [
     cdrtools
+    coreutils
     curl
     gawk
     gnugrep
