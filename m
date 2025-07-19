From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chroma: 2.15.0 -> 2.19.0
Date: Sat, 19 Jul 2025 21:36:37 +0000
Message-ID: <426766.patch.47fd69710510@nixpkgs.nixlore.dev>
In-Reply-To: <426766@nixpkgs.nixlore.dev>
References: <426766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426766/commits/47fd69710510380cdf7df8a569e35adfd1639abd
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/alecthomas/chroma/releases/tag/v2.16.0
https://github.com/alecthomas/chroma/releases/tag/v2.17.0
https://github.com/alecthomas/chroma/releases/tag/v2.17.1
https://github.com/alecthomas/chroma/releases/tag/v2.17.2
https://github.com/alecthomas/chroma/releases/tag/v2.18.0
https://github.com/alecthomas/chroma/releases/tag/v2.19.0
---
 pkgs/by-name/ch/chroma/package.nix |  4 ++--
 pkgs/by-name/ch/chroma/src.json    | 10 +++++-----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ch/chroma/package.nix b/pkgs/by-name/ch/chroma/package.nix
index 7dd707c5d280..929dbbb88b85 100644
--- a/pkgs/by-name/ch/chroma/package.nix
+++ b/pkgs/by-name/ch/chroma/package.nix
@@ -10,7 +10,7 @@ in
 
 buildGoModule rec {
   pname = "chroma";
-  version = "2.15.0";
+  version = "2.19.0";
 
   # To update:
   # nix-prefetch-git --rev v${version} https://github.com/alecthomas/chroma.git > src.json
@@ -21,7 +21,7 @@ buildGoModule rec {
     inherit (srcInfo) sha256;
   };
 
-  vendorHash = "sha256:14jg809xz647yv6sc8rnnksg2bpnn75panj8a2kdk2v87yrpq2zr";
+  vendorHash = "sha256-Gqldcp68Rn4wkfQptbmKUjkwLSb+qaFboJNfmWVkrPU=";
 
   modRoot = "./cmd/chroma";
 
diff --git a/pkgs/by-name/ch/chroma/src.json b/pkgs/by-name/ch/chroma/src.json
index e9cee45b9f29..1a5fd3cf2246 100644
--- a/pkgs/by-name/ch/chroma/src.json
+++ b/pkgs/by-name/ch/chroma/src.json
@@ -1,10 +1,10 @@
 {
   "url": "https://github.com/alecthomas/chroma.git",
-  "rev": "009385f9487ee14c8a54e49aaf4331fea0830310",
-  "date": "2024-12-30T09:27:18+11:00",
-  "path": "/nix/store/rr2cj4bmlfw803diwyfpbrpai35gifaw-chroma",
-  "sha256": "088w3aixwfk8s04iyb2mjn3kx5dl3gb9q14jzawabcdy2ar7iijn",
-  "hash": "sha256-VsZ4shK+saW4+pIEnNYbtJU+h5VVLB8J0Gg63qMaHCE=",
+  "rev": "adeac8f5dbfb6806a51bcf07eefd89fc8a0aee6a",
+  "date": "2025-07-01T09:59:45+10:00",
+  "path": "/nix/store/063ldbczafhxq02g5n28bxr1xnl6fwgd-chroma",
+  "sha256": "1r50gqbizi7l1l07syx9wgfyx1k8gzspmsbpk42jnwgw3h9dcw42",
+  "hash": "sha256-gnDWEhz8cSsFmXfpevV/aIbu3eOpe30ADfTEHxd+oOQ=",
   "fetchLFS": false,
   "fetchSubmodules": false,
   "deepClone": false,
