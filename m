From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kor: 0.7.0 -> 0.7.1
Date: Thu, 26 Nov 2026 02:46:15 +0000
Message-ID: <593405.patch.eeb787a26864@nixpkgs.nixlore.dev>
In-Reply-To: <593405@nixpkgs.nixlore.dev>
References: <593405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593405/commits/eeb787a26864b261df46adf89ecd048fcdbf6b9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kor/package.nix b/pkgs/by-name/ko/kor/package.nix
index b3e610f7f04c..6292ff3d47c3 100644
--- a/pkgs/by-name/ko/kor/package.nix
+++ b/pkgs/by-name/ko/kor/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kor";
-  version = "0.7.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "yonahd";
     repo = "kor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mIzNkH1JpnLMrjl+dxYJ8MpSzuX/11Zfv7Hn6SoyThg=";
+    hash = "sha256-qP6uFuykDZoYhDjVrB1KYDA878AfHPNWOazdo77CQUs=";
   };
 
   vendorHash = "sha256-3xcIrSm4BQ2AgwEr8X9q0W9RHscbgegzunUQV/Pb6Wo=";
