From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] bind: enable structuredAttrs
Date: Mon, 27 Jul 2026 19:12:02 +0000
Message-ID: <546392.patch.0a69d76548af@nixpkgs.nixlore.dev>
In-Reply-To: <546392@nixpkgs.nixlore.dev>
References: <546392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546392/commits/0a69d76548af9c7efc4068c8ee1219acb6842cc9
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3af077a023c39694c0c72d75f3c4e1922873c149)
---
 pkgs/by-name/bi/bind/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bi/bind/package.nix b/pkgs/by-name/bi/bind/package.nix
index 84d905730c01..383a26bfcd6e 100644
--- a/pkgs/by-name/bi/bind/package.nix
+++ b/pkgs/by-name/bi/bind/package.nix
@@ -109,6 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
   strictDeps = true;
+  __structuredAttrs = true;
 
   doCheck = with stdenv.hostPlatform; !isStatic && isLinux;
   checkTarget = "unit";
