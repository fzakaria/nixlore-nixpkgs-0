From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bookstack: 26.09.2 -> 26.09.3
Date: Tue, 17 Nov 2026 01:00:12 +0000
Message-ID: <589266.patch.f07446457ed7@nixpkgs.nixlore.dev>
In-Reply-To: <589266@nixpkgs.nixlore.dev>
References: <589266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589266/commits/f07446457ed78b090491bb88f70610a2fd29c853
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 180b6dcd3516c11bd395d875c3fae09aad755886)
---
 pkgs/by-name/bo/bookstack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bookstack/package.nix b/pkgs/by-name/bo/bookstack/package.nix
index b73a1d9a3fde..6f62809203fe 100644
--- a/pkgs/by-name/bo/bookstack/package.nix
+++ b/pkgs/by-name/bo/bookstack/package.nix
@@ -8,16 +8,16 @@
 
 php83.buildComposerProject2 (finalAttrs: {
   pname = "bookstack";
-  version = "26.09.2";
+  version = "26.09.3";
 
   src = fetchFromGitHub {
     owner = "bookstackapp";
     repo = "bookstack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j4Ttdhgmdd3TmE3MzHBLSLI1TJIicMKTo8V7eiX4Wno=";
+    hash = "sha256-0N0OffidXzeo2fFfD+ASkFjNa6zJhOSfbUG48aFmNdo=";
   };
 
-  vendorHash = "sha256-fYP4UZ/YUK2pR+OL5CnQ0ZLma2p/QWvNeL2JsDmvEr4=";
+  vendorHash = "sha256-3e9vgJVRS6Zjrd+xPIMwz+kvgGaHfcL57M2fz4F7y4U=";
 
   passthru = {
     phpPackage = php83;
