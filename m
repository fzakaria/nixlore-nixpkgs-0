From: "FlameFlag" <git@ps1.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chmlib: fix Darwin build by setting `-std=gnu17`
Date: Sun, 19 Apr 2026 16:27:54 +0000
Message-ID: <511484.patch.47173f58138f@nixpkgs.nixlore.dev>
In-Reply-To: <511484@nixpkgs.nixlore.dev>
References: <511484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511484/commits/47173f58138f178f44064b2fd055a68aa1d3682a
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs: https://github.com/NixOS/nixpkgs/issues/511329
---
 pkgs/by-name/ch/chmlib/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/chmlib/package.nix b/pkgs/by-name/ch/chmlib/package.nix
index 28653a09f920..bf05a2c965ac 100644
--- a/pkgs/by-name/ch/chmlib/package.nix
+++ b/pkgs/by-name/ch/chmlib/package.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation {
   configureFlags = [
     "--enable-examples"
     "--enable-devel"
+    "CFLAGS=-std=gnu17"
   ];
 
   meta = {
