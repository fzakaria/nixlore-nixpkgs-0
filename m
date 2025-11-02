From: "gileri" <e+pgp9225@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tt-rss: 0-unstable-2025-10-19 -> 0-unstable-2025-11-01
Date: Sun, 02 Nov 2025 19:36:32 +0000
Message-ID: <457887.patch.5f95f80a92e5@nixpkgs.nixlore.dev>
In-Reply-To: <457887@nixpkgs.nixlore.dev>
References: <457887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457887/commits/5f95f80a92e5ebbe1d5e256bffda29f3315e80cc
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-rss/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/tt-rss/package.nix b/pkgs/by-name/tt/tt-rss/package.nix
index 9d807e91d953..aed3e6f154b2 100644
--- a/pkgs/by-name/tt/tt-rss/package.nix
+++ b/pkgs/by-name/tt/tt-rss/package.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation rec {
   pname = "tt-rss";
-  version = "0-unstable-2025-10-19";
+  version = "0-unstable-2025-11-01";
 
   src = fetchgit {
     url = "https://github.com/tt-rss/tt-rss.git";
-    rev = "f12f46bd6e9d186c0854c15ce4edde229143b848";
-    hash = "sha256-lpb7aum7EkpHFT0kcMwiH83qAjL2iSso+jKeKqk63so=";
+    rev = "912162ad811869af334232d32fe6c79b3cf095ca";
+    hash = "sha256-2U9V4MTWGNZzdVr9AlH/S7KdBGPap+mm5/KieWLcF1A=";
   };
 
   installPhase = ''
