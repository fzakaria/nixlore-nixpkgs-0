From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: add pystache to fix zip export issue
Date: Tue, 17 Mar 2026 01:26:03 +0000
Message-ID: <500581.patch.fac58fcaef67@nixpkgs.nixlore.dev>
In-Reply-To: <500581@nixpkgs.nixlore.dev>
References: <500581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500581/commits/fac58fcaef67386bb6aff1f2fc5297ab1f415719
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested that zip exports work after this change.
---
 pkgs/by-name/ca/calibre/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 049a6aa34f5c..3fb3d27aaf79 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -135,6 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
         pykakasi
         pyqt-builder
         pyqt6
+        pystache
         python
         regex
         sip
