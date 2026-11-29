From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boring: 0.18.0 -> 0.18.2
Date: Sun, 29 Nov 2026 22:45:03 +0000
Message-ID: <595265.patch.7a4a30679605@nixpkgs.nixlore.dev>
In-Reply-To: <595265@nixpkgs.nixlore.dev>
References: <595265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595265/commits/7a4a3067960584130df7c2049b365b05f6b0a312
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boring/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/boring/package.nix b/pkgs/by-name/bo/boring/package.nix
index ddfd01c8aae5..26b4fc9558ec 100644
--- a/pkgs/by-name/bo/boring/package.nix
+++ b/pkgs/by-name/bo/boring/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "boring";
-  version = "0.18.0";
+  version = "0.18.2";
 
   src = fetchFromGitHub {
     owner = "alebeck";
     repo = "boring";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ljx2EtDN3UcyNfrnLH3RGKvyB+SQRLGLhYrbFJYIHtY=";
+    hash = "sha256-KWdlvB6vPP3pOzj/pe12cvQaRic6osg5NX2rrj0x8jo=";
   };
 
   nativeBuildInputs = [
