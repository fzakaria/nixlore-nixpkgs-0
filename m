From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wargus: remove unused inputs
Date: Tue, 16 Jun 2026 21:25:17 +0000
Message-ID: <532473.patch.357da74a86fd@nixpkgs.nixlore.dev>
In-Reply-To: <532473@nixpkgs.nixlore.dev>
References: <532473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532473/commits/357da74a86fd2db42597856390c3d5c2625c12e2
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wargus/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/wa/wargus/package.nix b/pkgs/by-name/wa/wargus/package.nix
index 3119d1b833d2..0a9d4c0deb6c 100644
--- a/pkgs/by-name/wa/wargus/package.nix
+++ b/pkgs/by-name/wa/wargus/package.nix
@@ -15,9 +15,6 @@
   zlib,
   bzip2,
   libpng,
-  dialog,
-  python3,
-  cdparanoia,
   ffmpeg,
 }:
 
