From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] e1s: 2.0.0 -> 2.1.0
Date: Thu, 03 Dec 2026 18:06:40 +0000
Message-ID: <597151.patch.abd7f1346ca8@nixpkgs.nixlore.dev>
In-Reply-To: <597151@nixpkgs.nixlore.dev>
References: <597151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597151/commits/abd7f1346ca8ffac1436d97308c118356fbcb2aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/e1/e1s/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/e1/e1s/package.nix b/pkgs/by-name/e1/e1s/package.nix
index b8737e517c1d..8c340bc14a67 100644
--- a/pkgs/by-name/e1/e1s/package.nix
+++ b/pkgs/by-name/e1/e1s/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "e1s";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "keidarcy";
     repo = "e1s";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bOG6txoreiP/buYO3rvcxhL1yAxlECkbwf9FqvWLz9k=";
+    hash = "sha256-vWr6tHLCXB05HbMOTwacW/MTAxV2WVhpd/6WJdW0ZFc=";
   };
 
-  vendorHash = "sha256-vVUuoAsoxVKDGxLOQBjOx56IiPWBbtYBJbJNq+kPV7A=";
+  vendorHash = "sha256-U4BQoW4ooT7+A1nMsnq5Mfo5jBp8CxzSkH2/MuSJYwo=";
 
   meta = {
     description = "Easily Manage AWS ECS Resources in Terminal";
