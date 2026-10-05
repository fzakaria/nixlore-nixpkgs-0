From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] pdns-recursor: drop unused lua input
Date: Mon, 05 Oct 2026 05:57:04 +0000
Message-ID: <570393.patch.01e561d5902e@nixpkgs.nixlore.dev>
In-Reply-To: <570393@nixpkgs.nixlore.dev>
References: <570393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570393/commits/01e561d5902e2d4cb7de0d075b4aec31ce75b82d
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdns-recursor/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdns-recursor/package.nix b/pkgs/by-name/pd/pdns-recursor/package.nix
index 8b5564834f6e..b7225a31d243 100644
--- a/pkgs/by-name/pd/pdns-recursor/package.nix
+++ b/pkgs/by-name/pd/pdns-recursor/package.nix
@@ -7,7 +7,6 @@
   nixosTests,
   openssl,
   systemd,
-  lua,
   luajit,
   protobuf,
   libsodium,
@@ -48,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     openssl
     systemd
-    lua
     luajit
     libsodium
     curl
