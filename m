From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdvd: 0-unstable-2026-09-19 -> 0-unstable-2026-11-17
Date: Thu, 26 Nov 2026 20:01:45 +0000
Message-ID: <593809.patch.22d7f43f47e2@nixpkgs.nixlore.dev>
In-Reply-To: <593809@nixpkgs.nixlore.dev>
References: <593809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593809/commits/22d7f43f47e29ea5385dd80554052e467e5cff22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdvd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cd/cdvd/package.nix b/pkgs/by-name/cd/cdvd/package.nix
index 9d5a34fccaf4..a8691d83c50c 100644
--- a/pkgs/by-name/cd/cdvd/package.nix
+++ b/pkgs/by-name/cd/cdvd/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "cdvd";
-  version = "0-unstable-2026-09-19";
+  version = "0-unstable-2026-11-17";
 
   src = fetchFromGitHub {
     owner = "Szmelc-INC";
     repo = "cdvd";
-    rev = "5a6ff849a58e0923a86045bfd90067f8cb7f8d67";
-    hash = "sha256-X3dRhW3/rvHOPD6SYT+7S3zLPC0GjYiru53gJUSq1BY=";
+    rev = "5e4d9e1267cfb63c90d803b09eeaf4483a9eb1a5";
+    hash = "sha256-p0K1sUtS31kohW5v1uRwQkr5ZPFp66U6SaN+erybBFU=";
   };
 
   strictDeps = true;
