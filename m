From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hnswlib: 0.8.0 -> 0.9.0
Date: Sun, 29 Mar 2026 02:34:24 +0000
Message-ID: <504568.patch.a05752f8f5a2@nixpkgs.nixlore.dev>
In-Reply-To: <504568@nixpkgs.nixlore.dev>
References: <504568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504568/commits/a05752f8f5a2aa1aa55069ba1783bb44bcfb9cb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hn/hnswlib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hn/hnswlib/package.nix b/pkgs/by-name/hn/hnswlib/package.nix
index 915a1ba23b7a..f93998809087 100644
--- a/pkgs/by-name/hn/hnswlib/package.nix
+++ b/pkgs/by-name/hn/hnswlib/package.nix
@@ -15,13 +15,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hnswlib";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "nmslib";
     repo = "hnswlib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1KkAX42j/I06KO4wCnDsDifN1JiENqYKR5NNHBjyuVA=";
+    hash = "sha256-tYzx92eKRFcZ+RW5mcAw1SFT5aRHvdDr9oBsWj6xZbg=";
   };
 
   # this is a header-only library, so we don't need to build it
