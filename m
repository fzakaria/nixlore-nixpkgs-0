From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fyne: 1.7.4 -> 1.7.5
Date: Sat, 05 Dec 2026 07:21:48 +0000
Message-ID: <597827.patch.7b08a2963663@nixpkgs.nixlore.dev>
In-Reply-To: <597827@nixpkgs.nixlore.dev>
References: <597827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597827/commits/7b08a2963663b820d2e56607d8710182e303b64c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 25bf72b56ecf18fd073dd68af3c181892edb8a2f)
---
 pkgs/by-name/fy/fyne/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
index f781ddd7d44c..c50de35aed01 100644
--- a/pkgs/by-name/fy/fyne/package.nix
+++ b/pkgs/by-name/fy/fyne/package.nix
@@ -15,13 +15,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "fyne";
-  version = "1.7.4";
+  version = "1.7.5";
 
   src = fetchFromGitHub {
     owner = "fyne-io";
     repo = "tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NY0YfqvM1JMtlYnO/yzQK4CsNPnmPigTMdNJ7bA4QWI=";
+    hash = "sha256-bW6HUM/b9OTukAV6435pQhTQ6cQFECbOi9y5Vx2nLzA=";
   };
 
   vendorHash = "sha256-brLtfcKdsUg/X39ARPwbk/5QJQyOBUL2a7W2mvD9dtw=";
