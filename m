From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] eid-mw: use `makeBinaryWrapper`
Date: Mon, 27 Oct 2025 22:09:27 +0000
Message-ID: <456307.patch.0adfb6bff3c2@nixpkgs.nixlore.dev>
In-Reply-To: <456307@nixpkgs.nixlore.dev>
References: <456307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456307/commits/0adfb6bff3c2ab08aee8c1fe1a1202f69d5f97d7
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eid-mw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ei/eid-mw/package.nix b/pkgs/by-name/ei/eid-mw/package.nix
index 0664e0a80fe9..8e3c58dca6bf 100644
--- a/pkgs/by-name/ei/eid-mw/package.nix
+++ b/pkgs/by-name/ei/eid-mw/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   autoconf-archive,
   autoreconfHook,
-  makeWrapper,
+  makeBinaryWrapper,
   pkg-config,
   replaceVarsWith,
   curl,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     autoreconfHook
     autoconf-archive
     pkg-config
-    makeWrapper
+    makeBinaryWrapper
   ];
   buildInputs = [
     curl
