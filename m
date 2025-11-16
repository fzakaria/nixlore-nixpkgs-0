From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanoflann: 1.7.1 -> 1.9.0
Date: Sun, 16 Nov 2025 17:53:00 +0000
Message-ID: <462309.patch.20fc997a3ec7@nixpkgs.nixlore.dev>
In-Reply-To: <462309@nixpkgs.nixlore.dev>
References: <462309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462309/commits/20fc997a3ec76d6f88918f7ee6feb8ab5ea20d3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanoflann/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nanoflann/package.nix b/pkgs/by-name/na/nanoflann/package.nix
index c64a1440fb19..e3ef4eaa511d 100644
--- a/pkgs/by-name/na/nanoflann/package.nix
+++ b/pkgs/by-name/na/nanoflann/package.nix
@@ -7,14 +7,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.7.1";
+  version = "1.9.0";
   pname = "nanoflann";
 
   src = fetchFromGitHub {
     owner = "jlblancoc";
     repo = "nanoflann";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-A258WrJeHVrl5CMyzN2kq5fEOBaVU3VzrKWnEFNd35c=";
+    hash = "sha256-HNeeMb7T0FyufE3TwzX8WQhREIdE7gZ8l7Q0BQb1P7I=";
   };
 
   nativeBuildInputs = [ cmake ];
