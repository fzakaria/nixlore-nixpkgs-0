From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-fonts: 0-unstable-2026-11-08 -> 0-unstable-2026-11-26
Date: Fri, 27 Nov 2026 01:01:35 +0000
Message-ID: <593931.patch.d2b41a979045@nixpkgs.nixlore.dev>
In-Reply-To: <593931@nixpkgs.nixlore.dev>
References: <593931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593931/commits/d2b41a979045989df92d99a7b4fd91a353b5ce3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-fonts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/google-fonts/package.nix b/pkgs/by-name/go/google-fonts/package.nix
index ae64427c4082..937024768294 100644
--- a/pkgs/by-name/go/google-fonts/package.nix
+++ b/pkgs/by-name/go/google-fonts/package.nix
@@ -8,7 +8,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "google-fonts";
-  version = "0-unstable-2026-11-08";
+  version = "0-unstable-2026-11-26";
 
   # Adobe Blank is split out in a separate output,
   # because it causes crashes with `libfontconfig`.
@@ -21,8 +21,8 @@ stdenvNoCC.mkDerivation {
   src = fetchFromGitHub {
     owner = "google";
     repo = "fonts";
-    rev = "5bb28733cec313b63fbd415b574b5ae35c8aa8b8";
-    hash = "sha256-jhJHGJNm3pPqDDcGr7y2oc9esVmCmBrS0xxY9KMfhuM=";
+    rev = "5026800714d07231937d92eb4cceabf06e05d74e";
+    hash = "sha256-fSyJ+yJOQbN+bW3sxWRtFACe7zv6nPUobrFof6KEoYo=";
   };
 
   postPatch = ''
