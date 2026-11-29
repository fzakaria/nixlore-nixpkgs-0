From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freelens-bin: 2.0.0 -> 2.1.0
Date: Sun, 29 Nov 2026 09:12:13 +0000
Message-ID: <594954.patch.a1291e1eda26@nixpkgs.nixlore.dev>
In-Reply-To: <594954@nixpkgs.nixlore.dev>
References: <594954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594954/commits/a1291e1eda26950436fe877f974b5c99ef7c4caa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freelens-bin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/freelens-bin/package.nix b/pkgs/by-name/fr/freelens-bin/package.nix
index 9dc34a97f9e3..588f1018e932 100644
--- a/pkgs/by-name/fr/freelens-bin/package.nix
+++ b/pkgs/by-name/fr/freelens-bin/package.nix
@@ -16,20 +16,20 @@
 let
 
   pname = "freelens-bin";
-  version = "2.0.0";
+  version = "2.1.0";
 
   sources = {
     x86_64-linux = {
       url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-linux-amd64.AppImage";
-      hash = "sha256-NyoBl2UXCtQgsCJNZT1Ijr68QfqpcgUvo98TN8LLEdE=";
+      hash = "sha256-D3xaJA7e5mTSXxwYKDp6Z62Y3PM/TQPMMZv1gb/tG9I=";
     };
     aarch64-linux = {
       url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-linux-arm64.AppImage";
-      hash = "sha256-1JFCwg/+e004G6frTULh8aCuYVzkNXIPQbS4MJyborw=";
+      hash = "sha256-yrYLSKDR/SryOLGfAXzALi/Oe/14M/b4dLWQxvsJ9gY=";
     };
     aarch64-darwin = {
       url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-macos-arm64.dmg";
-      hash = "sha256-WEErbbNnxOfwgbHuFLhM7PDZ7QDLWFP+erz0DqBiA7U=";
+      hash = "sha256-1OAVXEKego7dXA/dER4N/SGBDmONK6rJUaZ399ieYwA=";
     };
   };
 
