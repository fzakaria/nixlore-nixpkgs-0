From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gpgmepp: split outputs
Date: Sun, 21 Dec 2025 15:53:34 +0000
Message-ID: <472985.patch.fa233c97dc42@nixpkgs.nixlore.dev>
In-Reply-To: <472985@nixpkgs.nixlore.dev>
References: <472985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472985/commits/fa233c97dc423a169882eb41c0f66cfd13aa62df
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/gp/gpgmepp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gp/gpgmepp/package.nix b/pkgs/by-name/gp/gpgmepp/package.nix
index c802a7a3a015..1c8225759bd1 100644
--- a/pkgs/by-name/gp/gpgmepp/package.nix
+++ b/pkgs/by-name/gp/gpgmepp/package.nix
@@ -16,6 +16,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1HlgScBnCKJvMJb3SO8JU0fho8HlcFYXAf6VLD9WU4I=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   patches = [
     ./0001-Fix-handling-of-absolute-install-dirs-in-.pc-install.patch
     ./0001-Don-t-hardcode-include-as-includedir.patch
