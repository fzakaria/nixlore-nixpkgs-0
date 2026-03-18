From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] suricata: 8.0.7 -> 8.0.8
Date: Wed, 18 Mar 2026 01:31:37 +0000
Message-ID: <500891.patch.b19c95386c83@nixpkgs.nixlore.dev>
In-Reply-To: <500891@nixpkgs.nixlore.dev>
References: <500891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500891/commits/b19c95386c8329c81292df8bfc3e2d74119e677d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/suricata/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/suricata/package.nix b/pkgs/by-name/su/suricata/package.nix
index 25e577f0f4d9..8d70261b356a 100644
--- a/pkgs/by-name/su/suricata/package.nix
+++ b/pkgs/by-name/su/suricata/package.nix
@@ -38,11 +38,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "suricata";
-  version = "8.0.7";
+  version = "8.0.8";
 
   src = fetchurl {
     url = "https://www.openinfosecfoundation.org/download/suricata-${finalAttrs.version}.tar.gz";
-    hash = "sha256-qdRqnI9A6B+KbfPswsWpqOjamFh2KZEI2S2lR8ATuow=";
+    hash = "sha256-u1a7rrTagbTJDmEUj5O3ieqSRBIgc4i8nLoKesaiSo8=";
   };
 
   patches = lib.optionals stdenv.hostPlatform.is64bit [
