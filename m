From: =?utf-8?q?Motiejus_Jak=C5=A1tys?= <motiejus@jakstys.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] undocker: fix upstream URL
Date: Mon, 24 Aug 2026 19:25:03 +0000
Message-ID: <556172.patch.3bcc29e753a4@nixpkgs.nixlore.dev>
In-Reply-To: <556172@nixpkgs.nixlore.dev>
References: <556172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556172/commits/3bcc29e753a40fc786f6dd785257e99e3c59f583
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently removed the "org" prefix from my git hosting suite and
maintain an override.

Let's switch to the correct url.

(cherry picked from commit b76af5e4313892122738b5a50f096414dd2d869b)
---
 pkgs/by-name/un/undocker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/undocker/package.nix b/pkgs/by-name/un/undocker/package.nix
index f89745d4410a..a5786735ea41 100644
--- a/pkgs/by-name/un/undocker/package.nix
+++ b/pkgs/by-name/un/undocker/package.nix
@@ -7,7 +7,7 @@
 let
   version = "1.2.3";
   src = fetchgit {
-    url = "https://git.jakstys.lt/motiejus/undocker.git";
+    url = "https://git.jakstys.lt/undocker.git";
     rev = "v${version}";
     hash = "sha256-hyP85pYtXxucAliilUt9Y2qnrfPeSjeGsYEFJndJWyA=";
   };
@@ -25,7 +25,7 @@ buildGoModule {
   vendorHash = null;
 
   meta = {
-    homepage = "https://git.jakstys.lt/motiejus/undocker";
+    homepage = "https://git.jakstys.lt/undocker";
     description = "CLI tool to convert a Docker image to a flattened rootfs tarball";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
