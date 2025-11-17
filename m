From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osm2pgsql: fix build
Date: Mon, 17 Nov 2025 06:03:13 +0000
Message-ID: <462483.patch.4039adafc454@nixpkgs.nixlore.dev>
In-Reply-To: <462483@nixpkgs.nixlore.dev>
References: <462483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462483/commits/4039adafc454106fbe46f4b26ab5f21852f77793
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osm2pgsql/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osm2pgsql/package.nix b/pkgs/by-name/os/osm2pgsql/package.nix
index c61a4a842e3e..333037b46906 100644
--- a/pkgs/by-name/os/osm2pgsql/package.nix
+++ b/pkgs/by-name/os/osm2pgsql/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   expat,
-  fmt,
+  fmt_11,
   proj,
   bzip2,
   cli11,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     bzip2
     cli11
     expat
-    fmt
+    fmt_11
     libosmium
     libpq
     nlohmann_json
