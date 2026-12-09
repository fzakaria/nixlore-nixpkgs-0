From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onedpl: 2022.14.0 -> 2022.15.0
Date: Wed, 09 Dec 2026 07:34:21 +0000
Message-ID: <599721.patch.76b8018dcac8@nixpkgs.nixlore.dev>
In-Reply-To: <599721@nixpkgs.nixlore.dev>
References: <599721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599721/commits/76b8018dcac836db3a193e8b657d52b80e2dbc5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onedpl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onedpl/package.nix b/pkgs/by-name/on/onedpl/package.nix
index b18cc2375925..79f5339e4186 100644
--- a/pkgs/by-name/on/onedpl/package.nix
+++ b/pkgs/by-name/on/onedpl/package.nix
@@ -8,7 +8,7 @@
 }:
 intelLlvmStdenv.mkDerivation (finalAttrs: {
   pname = "onedpl";
-  version = "2022.14.0";
+  version = "2022.15.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -17,7 +17,7 @@ intelLlvmStdenv.mkDerivation (finalAttrs: {
     owner = "uxlfoundation";
     repo = "oneDPL";
     tag = "oneDPL-release-${finalAttrs.version}";
-    hash = "sha256-0MvUSxT1DYXAGJ5JzdYLPm9B8vg3DKTY50bpMp4ysaU=";
+    hash = "sha256-ZkywUV9/HCXfwuOmKNx92VvA/a9BoklrGUjyLA4KzTE=";
   };
 
   nativeBuildInputs = [
