From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libvirt: remove xhtml1
Date: Fri, 24 Jul 2026 10:21:33 +0000
Message-ID: <545189.patch.38ac535cc663@nixpkgs.nixlore.dev>
In-Reply-To: <545189@nixpkgs.nixlore.dev>
References: <545189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545189/commits/38ac535cc66317d6ad746286944bfb37630fed5e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvirt/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index 084657ebe830..19c9f2eb127f 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -37,7 +37,6 @@
   runtimeShell,
   stdenv,
   replaceVars,
-  xhtml1,
   json_c,
   writeScript,
   writeShellApplication,
@@ -233,7 +232,6 @@ stdenv.mkDerivation rec {
     libxml2
     python3
     readline
-    xhtml1
     json_c
   ]
   ++ lib.optionals isLinux [
