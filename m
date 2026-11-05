From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freelens-bin: 1.10.3 -> 2.0.0
Date: Thu, 05 Nov 2026 19:33:00 +0000
Message-ID: <583755.patch.fb72f0b03a65@nixpkgs.nixlore.dev>
In-Reply-To: <583755@nixpkgs.nixlore.dev>
References: <583755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583755/commits/fb72f0b03a6530be820bb07ebf80b72966a7f0db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freelens-bin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/freelens-bin/package.nix b/pkgs/by-name/fr/freelens-bin/package.nix
index c47620a40201..9dc34a97f9e3 100644
--- a/pkgs/by-name/fr/freelens-bin/package.nix
+++ b/pkgs/by-name/fr/freelens-bin/package.nix
@@ -16,20 +16,20 @@
 let
 
   pname = "freelens-bin";
-  version = "1.10.3";
+  version = "2.0.0";
 
   sources = {
     x86_64-linux = {
       url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-linux-amd64.AppImage";
-      hash = "sha256-W+RokOsT4WdVm4Yrmm8kbu7ApydhwLPpGmRjKTI1gek=";
+      hash = "sha256-NyoBl2UXCtQgsCJNZT1Ijr68QfqpcgUvo98TN8LLEdE=";
     };
     aarch64-linux = {
       url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-linux-arm64.AppImage";
-      hash = "sha256-2aAw90YfTPDkiehj1ziurBeILEuEOmbJeUV2d7Bbmo4=";
+      hash = "sha256-1JFCwg/+e004G6frTULh8aCuYVzkNXIPQbS4MJyborw=";
     };
     aarch64-darwin = {
       url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-macos-arm64.dmg";
-      hash = "sha256-rjPhHV24WNofZK4sT3yjg1eGeAvLKvAuVf51bwiQBBk=";
+      hash = "sha256-WEErbbNnxOfwgbHuFLhM7PDZ7QDLWFP+erz0DqBiA7U=";
     };
   };
 
