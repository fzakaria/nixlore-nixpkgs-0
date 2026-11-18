From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xepub: 1.0.3 -> 1.0.4
Date: Wed, 18 Nov 2026 01:40:21 +0000
Message-ID: <589720.patch.02305bfa6030@nixpkgs.nixlore.dev>
In-Reply-To: <589720@nixpkgs.nixlore.dev>
References: <589720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589720/commits/02305bfa6030183096f123c16bf37401c8dec816
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xepub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xepub/package.nix b/pkgs/by-name/xe/xepub/package.nix
index 099fd518e9c3..286b58c123a4 100644
--- a/pkgs/by-name/xe/xepub/package.nix
+++ b/pkgs/by-name/xe/xepub/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xepub";
-  version = "1.0.3";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "xepub";
     tag = finalAttrs.version;
-    hash = "sha256-4/xsEuXWbMdHN9aeMoF2xkSL+7h6Sv+6odENuD0oIHk=";
+    hash = "sha256-BisnlJScDG17Ffcv+YUP7M9XW0fBUwYUOH8VNs2p8FI=";
   };
 
   strictDeps = true;
