From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] osm2pgsql: pyosmium to osmium
Date: Mon, 27 Jul 2026 11:39:51 +0000
Message-ID: <546265.patch.1f580ada731a@nixpkgs.nixlore.dev>
In-Reply-To: <546265@nixpkgs.nixlore.dev>
References: <546265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546265/commits/1f580ada731a4a555054ca2e6fc88c198762fd71
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osm2pgsql/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/osm2pgsql/package.nix b/pkgs/by-name/os/osm2pgsql/package.nix
index ba1b472acb0e..dd679d231b4d 100644
--- a/pkgs/by-name/os/osm2pgsql/package.nix
+++ b/pkgs/by-name/os/osm2pgsql/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     (python3.withPackages (
       p: with p; [
         psycopg2
-        pyosmium
+        osmium
       ]
     ))
     zlib
