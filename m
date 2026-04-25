From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trinity: 1.9-unstable-2026-04-11 -> 1.9-unstable-2026-05-12
Date: Sat, 25 Apr 2026 13:52:50 +0000
Message-ID: <513377.patch.5d5af9f06992@nixpkgs.nixlore.dev>
In-Reply-To: <513377@nixpkgs.nixlore.dev>
References: <513377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513377/commits/5d5af9f06992ce964abe63804fa2cf33cc00046c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trinity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trinity/package.nix b/pkgs/by-name/tr/trinity/package.nix
index 27d7977c7e45..34e64c9d83af 100644
--- a/pkgs/by-name/tr/trinity/package.nix
+++ b/pkgs/by-name/tr/trinity/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "trinity";
-  version = "1.9-unstable-2026-04-11";
+  version = "1.9-unstable-2026-05-12";
 
   src = fetchFromGitHub {
     owner = "kernelslacker";
     repo = "trinity";
-    rev = "4ecfd4492750cc7a92e0ccba197a308c5456b564";
-    hash = "sha256-4n44ZqA7T9SoQdUwXa4LJIDwyU91rV0lRMGiQqxTn1c=";
+    rev = "3d8e000aaff39ff1a24aee68d3f2b4f70e971bc2";
+    hash = "sha256-ZPFSWot6T7o2Hg+1KvAF0nYKC+5kW92m+j9h4Gp5kBs=";
   };
 
   postPatch = ''
