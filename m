From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rclip: fix build
Date: Fri, 29 Aug 2025 21:55:44 +0000
Message-ID: <438397.patch.ee02dcf8d72a@nixpkgs.nixlore.dev>
In-Reply-To: <438397@nixpkgs.nixlore.dev>
References: <438397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438397/commits/ee02dcf8d72a4acbeb3f2e7b5c9638c6de9282e5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rclip/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rc/rclip/package.nix b/pkgs/by-name/rc/rclip/package.nix
index dd51c9af3b17..d2a5ca838625 100644
--- a/pkgs/by-name/rc/rclip/package.nix
+++ b/pkgs/by-name/rc/rclip/package.nix
@@ -33,6 +33,7 @@ python3Packages.buildPythonApplication rec {
 
   pythonRelaxDeps = [
     "numpy"
+    "open_clip_torch"
     "pillow"
     "rawpy"
     "torch"
