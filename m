From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocksdb: 10.10.1 -> 11.14.0
Date: Sat, 08 Aug 2026 05:24:13 +0000
Message-ID: <550391.patch.2deaccd409a9@nixpkgs.nixlore.dev>
In-Reply-To: <550391@nixpkgs.nixlore.dev>
References: <550391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550391/commits/2deaccd409a96456c1decf542f48139d827f81b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rocksdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rocksdb/package.nix b/pkgs/by-name/ro/rocksdb/package.nix
index f92b39b53ecc..602ccef51c4c 100644
--- a/pkgs/by-name/ro/rocksdb/package.nix
+++ b/pkgs/by-name/ro/rocksdb/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocksdb";
-  version = "10.10.1";
+  version = "11.14.0";
 
   src = fetchFromGitHub {
     owner = "meta";
     repo = "rocksdb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gszW+YY8ZZ7cRVCIXuahGopqqswNRnagZLUYYmRxzGY=";
+    hash = "sha256-8jnZY10OMUEzynqzkqMBCe9OPGsvRGoZG5rweDHWgDc=";
   };
 
   patches = lib.optional (
