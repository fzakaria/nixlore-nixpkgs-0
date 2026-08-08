From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnfs: 6.0.2 -> 8.0.1
Date: Sat, 08 Aug 2026 02:22:51 +0000
Message-ID: <550370.patch.8971763c5d5f@nixpkgs.nixlore.dev>
In-Reply-To: <550370@nixpkgs.nixlore.dev>
References: <550370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550370/commits/8971763c5d5f53a2c8edfbc2be477a1bac901602
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnfs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnfs/package.nix b/pkgs/by-name/li/libnfs/package.nix
index 60c527970028..35a33236573c 100644
--- a/pkgs/by-name/li/libnfs/package.nix
+++ b/pkgs/by-name/li/libnfs/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnfs";
-  version = "6.0.2";
+  version = "8.0.1";
 
   src = fetchFromGitHub {
     owner = "sahlberg";
     repo = "libnfs";
     tag = "libnfs-${finalAttrs.version}";
-    hash = "sha256-uD7PtW2rcpGVzqD6U0DXK1gUaCKlKh+p+i6CW6jLGdw=";
+    hash = "sha256-KjR8H4U0drxK/L1LXS2r909p8MUCT4zh3FGuWM2gfzc=";
   };
 
   nativeBuildInputs = [ cmake ];
