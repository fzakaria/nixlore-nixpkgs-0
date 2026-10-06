From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyrra: 0.10.1 -> 0.10.2
Date: Tue, 06 Oct 2026 06:55:37 +0000
Message-ID: <570788.patch.56167b28f178@nixpkgs.nixlore.dev>
In-Reply-To: <570788@nixpkgs.nixlore.dev>
References: <570788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570788/commits/56167b28f1787d5a52391dc82fbb8748ca41f39d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyrra/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyrra/package.nix b/pkgs/by-name/py/pyrra/package.nix
index ff2ccf9d452e..edde56d23ffa 100644
--- a/pkgs/by-name/py/pyrra/package.nix
+++ b/pkgs/by-name/py/pyrra/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "pyrra";
-  version = "0.10.1";
+  version = "0.10.2";
 
   src = fetchFromGitHub {
     owner = "pyrra-dev";
     repo = "pyrra";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-szIDkCLp0zCjrWguw7UpC1p/BiN5orvtBmyPvcgbeeU=";
+    hash = "sha256-mm37W8IsUzMl8zRElYo6rtAoctBMs2av5uHqVuHH63w=";
   };
 
   vendorHash = "sha256-/IKzAsA3/2ygW7RocxFq4KmJj1z8ZSdx7wyxWeULet8=";
