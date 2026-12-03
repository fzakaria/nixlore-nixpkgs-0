From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spiffe-helper: 0.12.3 -> 0.12.4
Date: Thu, 03 Dec 2026 11:04:09 +0000
Message-ID: <597029.patch.57aafac3467a@nixpkgs.nixlore.dev>
In-Reply-To: <597029@nixpkgs.nixlore.dev>
References: <597029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597029/commits/57aafac3467a43ee6a7de6b8d0f28576f240b5b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spiffe-helper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spiffe-helper/package.nix b/pkgs/by-name/sp/spiffe-helper/package.nix
index 1ec5fa31729b..89c3ff42203c 100644
--- a/pkgs/by-name/sp/spiffe-helper/package.nix
+++ b/pkgs/by-name/sp/spiffe-helper/package.nix
@@ -7,16 +7,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "spiffe-helper";
-  version = "0.12.3";
+  version = "0.12.4";
 
   src = fetchFromGitHub {
     owner = "spiffe";
     repo = "spiffe-helper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wg9Ijtf9iwua/CPKd/iCw638qL30RlAGAbE1FLSiTfY=";
+    hash = "sha256-iglwZAc90r9VJ3BoYAsK0fmvikCJrj4301vJt/jaqzQ=";
   };
 
-  vendorHash = "sha256-m0leI9dGckceaiFPG7l+oNg3cxRbhk0ZpdD9M3EvxSI=";
+  vendorHash = "sha256-ZCCh+eE8SqT/0kKlUeLQOXXGU/pfESpTpnHuQEu2cZI=";
 
   ldflags = [
     "-s"
