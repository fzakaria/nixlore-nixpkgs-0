From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotcut: 26.2.26 -> 26.4.6
Date: Sat, 20 Dec 2025 09:36:43 +0000
Message-ID: <472647.patch.181a6dce3e4b@nixpkgs.nixlore.dev>
In-Reply-To: <472647@nixpkgs.nixlore.dev>
References: <472647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472647/commits/181a6dce3e4bd2c4f395f0c4b096af9ba89a4704
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shotcut/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shotcut/package.nix b/pkgs/by-name/sh/shotcut/package.nix
index da37008fa74b..009f81875969 100644
--- a/pkgs/by-name/sh/shotcut/package.nix
+++ b/pkgs/by-name/sh/shotcut/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shotcut";
-  version = "26.2.26";
+  version = "26.4.6";
 
   src = fetchFromGitHub {
     owner = "mltframework";
     repo = "shotcut";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dOkk2LGFtuCvec8NGoSIjAXQsCZcnx2fB3h6KWFeHj4=";
+    hash = "sha256-1NAu9qm9dfzX7M+sSPCy9fEAAG+y2dyuUtR+hsL8BtA=";
   };
 
   nativeBuildInputs = [
