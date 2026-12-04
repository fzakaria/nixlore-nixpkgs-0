From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brutespray: 2.7.9 -> 2.7.10
Date: Fri, 04 Dec 2026 09:01:39 +0000
Message-ID: <597426.patch.d514b0220243@nixpkgs.nixlore.dev>
In-Reply-To: <597426@nixpkgs.nixlore.dev>
References: <597426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597426/commits/d514b0220243098ec6b07d47b1616647b5509a54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brutespray/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/brutespray/package.nix b/pkgs/by-name/br/brutespray/package.nix
index d9b0a0990302..35e5cbbb1983 100644
--- a/pkgs/by-name/br/brutespray/package.nix
+++ b/pkgs/by-name/br/brutespray/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "brutespray";
-  version = "2.7.9";
+  version = "2.7.10";
 
   src = fetchFromGitHub {
     owner = "x90skysn3k";
     repo = "brutespray";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Unmqn/uj0MAefb90Q4D3BHz/4PayjWxEFxj3VSdzv9Y=";
+    hash = "sha256-IDaXddoepPbSxDT7JeoJed+4oIJQXfW9QTYJXEXr2ek=";
   };
 
-  vendorHash = "sha256-4+AkzV6jUCNVyZXc8ldtHi6alhuoFXaiDLPBC+bP81U=";
+  vendorHash = "sha256-KLeACZAHf/jyEXDg2jJtQuIG8J3o5PC0bQjuITY9n6c=";
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
