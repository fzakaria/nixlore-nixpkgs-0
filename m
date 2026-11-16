From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bookstack: 26.09.2 -> 26.09.3
Date: Mon, 16 Nov 2026 20:18:55 +0000
Message-ID: <589156.patch.180b6dcd3516@nixpkgs.nixlore.dev>
In-Reply-To: <589156@nixpkgs.nixlore.dev>
References: <589156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589156/commits/180b6dcd3516c11bd395d875c3fae09aad755886
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
