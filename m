From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ulogd: remove unnecessary `autogen` dependency
Date: Fri, 20 Mar 2026 05:22:37 +0000
Message-ID: <501519.patch.97075fc08e4a@nixpkgs.nixlore.dev>
In-Reply-To: <501519@nixpkgs.nixlore.dev>
References: <501519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501519/commits/97075fc08e4ac1ffa6b739524bd3f46e6bb8a6a7
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ulogd/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ul/ulogd/package.nix b/pkgs/by-name/ul/ulogd/package.nix
index 8157163b7c87..bb009331cd4d 100644
--- a/pkgs/by-name/ul/ulogd/package.nix
+++ b/pkgs/by-name/ul/ulogd/package.nix
@@ -9,7 +9,6 @@
   libnfnetlink,
   automake,
   autoconf,
-  autogen,
   libtool,
   libpq,
   libmysqlclient,
@@ -70,7 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     automake
     autoconf
-    autogen
     libtool
     linuxdoc-tools
   ];
