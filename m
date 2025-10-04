From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] ssldump: change to bsd4 licenses
Date: Sat, 04 Oct 2025 14:58:22 +0000
Message-ID: <448555.patch.280114e2d9de@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/280114e2d9de9517ebf04c5d3ca5c09db98ed7dc
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssldump/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ss/ssldump/package.nix b/pkgs/by-name/ss/ssldump/package.nix
index c7927eb92acb..179895dda9e9 100644
--- a/pkgs/by-name/ss/ssldump/package.nix
+++ b/pkgs/by-name/ss/ssldump/package.nix
@@ -34,7 +34,10 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "SSLv3/TLS network protocol analyzer";
     homepage = "https://ssldump.sourceforge.net";
-    license = "BSD-style";
+    license = with lib.licenses; [
+      bsdOriginal
+      bsdOriginalShortened
+    ];
     maintainers = with maintainers; [ aycanirican ];
     platforms = platforms.unix;
     mainProgram = "ssldump";
