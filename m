From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmscon: 10.1.0 -> 10.1.1
Date: Mon, 09 Nov 2026 03:19:19 +0000
Message-ID: <585244.patch.9b486e3b2874@nixpkgs.nixlore.dev>
In-Reply-To: <585244@nixpkgs.nixlore.dev>
References: <585244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585244/commits/9b486e3b28748330fa39b69d6e6f18dff7193d59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmscon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
index 2a0183a0da08..d9ef98c042c5 100644
--- a/pkgs/by-name/km/kmscon/package.nix
+++ b/pkgs/by-name/km/kmscon/package.nix
@@ -33,13 +33,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "kmscon";
-  version = "10.1.0";
+  version = "10.1.1";
 
   src = fetchFromGitHub {
     owner = "kmscon";
     repo = "kmscon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UqsZsefjTYaybA2QRQ+7GjV3o3YF7VQMU3cdR/cri48=";
+    hash = "sha256-OISEwWBrZTnxfmvr9p+fVjM7cnF6GtAFiLmBTOW54N4=";
   };
 
   strictDeps = true;
