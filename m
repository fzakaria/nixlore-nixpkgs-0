From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alfaview: 9.24.1 -> 9.26.6
Date: Thu, 26 Feb 2026 00:51:19 +0000
Message-ID: <494204.patch.2868833a7e09@nixpkgs.nixlore.dev>
In-Reply-To: <494204@nixpkgs.nixlore.dev>
References: <494204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494204/commits/2868833a7e0934bef07339358f5adb9fff9f9b52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alfaview/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alfaview/package.nix b/pkgs/by-name/al/alfaview/package.nix
index 9c5cad8b3489..ce7c9c69dcae 100644
--- a/pkgs/by-name/al/alfaview/package.nix
+++ b/pkgs/by-name/al/alfaview/package.nix
@@ -31,11 +31,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "alfaview";
-  version = "9.24.1";
+  version = "9.26.6";
 
   src = fetchurl {
     url = "https://assets.alfaview.com/stable/linux/deb/alfaview_${finalAttrs.version}.deb";
-    hash = "sha256-vRo5ZD3yYTWhR6fbc/HFtBBbYuq3cGbxPuDlSt5D8XM=";
+    hash = "sha256-IGhwEZYVg/lLeLhayUHMbjmhTozbllP1Vrmk4Fdgf7k=";
   };
 
   nativeBuildInputs = [
