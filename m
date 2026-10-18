From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nng: 1.12.4 -> 2.1.0
Date: Sun, 18 Oct 2026 19:46:03 +0000
Message-ID: <575729.patch.70bb4b1c694c@nixpkgs.nixlore.dev>
In-Reply-To: <575729@nixpkgs.nixlore.dev>
References: <575729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575729/commits/70bb4b1c694c43c2c24b9ba95402ba589d6de34e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nn/nng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nn/nng/package.nix b/pkgs/by-name/nn/nng/package.nix
index e0ed0dc62364..ae9b14b4f0ec 100644
--- a/pkgs/by-name/nn/nng/package.nix
+++ b/pkgs/by-name/nn/nng/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nng";
-  version = "1.12.4";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "nanomsg";
     repo = "nng";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-mAYqCullaqNh82Lvg603gHzvhPnhhLFC5fDu6Qt1Hz0=";
+    hash = "sha256-3pHdIXJk7+ySXdmSV0OH/qfbQi1gauc3bHMpPuAIUYs=";
   };
 
   nativeBuildInputs = [
