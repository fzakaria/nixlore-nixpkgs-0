From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trinity: 1.9-unstable-2025-09-02 -> 1.9-unstable-2026-04-11
Date: Sun, 22 Mar 2026 20:11:21 +0000
Message-ID: <502293.patch.d227757d41e5@nixpkgs.nixlore.dev>
In-Reply-To: <502293@nixpkgs.nixlore.dev>
References: <502293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502293/commits/d227757d41e50b1b0c468baa045ea74f5ab87a2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trinity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trinity/package.nix b/pkgs/by-name/tr/trinity/package.nix
index fb21b1c18468..27d7977c7e45 100644
--- a/pkgs/by-name/tr/trinity/package.nix
+++ b/pkgs/by-name/tr/trinity/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "trinity";
-  version = "1.9-unstable-2025-09-02";
+  version = "1.9-unstable-2026-04-11";
 
   src = fetchFromGitHub {
     owner = "kernelslacker";
     repo = "trinity";
-    rev = "294c46522620afffd7b57af7ef743131ff55a488";
-    hash = "sha256-Fm9bwJ/ofDgSbe/YUgl22Rf0F+NCV32xLPA2kw36zFs=";
+    rev = "4ecfd4492750cc7a92e0ccba197a308c5456b564";
+    hash = "sha256-4n44ZqA7T9SoQdUwXa4LJIDwyU91rV0lRMGiQqxTn1c=";
   };
 
   postPatch = ''
