From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] metabigor: 2.1.0 -> 2.2.0
Date: Sat, 08 Aug 2026 19:46:11 +0000
Message-ID: <550576.patch.cb742086e8d1@nixpkgs.nixlore.dev>
In-Reply-To: <550576@nixpkgs.nixlore.dev>
References: <550576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550576/commits/cb742086e8d1121bf2ad651a5f2798e95054e3d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metabigor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/metabigor/package.nix b/pkgs/by-name/me/metabigor/package.nix
index d72792a11a66..e61df2b864bf 100644
--- a/pkgs/by-name/me/metabigor/package.nix
+++ b/pkgs/by-name/me/metabigor/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "metabigor";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "j3ssie";
     repo = "metabigor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sFrcre4S2VTmKFzBLCkFXLr+HW/WZ0XhMEFl7N1WgOA=";
+    hash = "sha256-zlgPlCNNE6y4L4+Urw/EbNMwzSnOajILDHaT7HPVRqM=";
   };
 
-  vendorHash = "sha256-GN069be+ZUXBA0d8Mq4ffgTM8JHlDhlVZCw2AyAxVHw=";
+  vendorHash = "sha256-hqFu2sUh2M0vO7/Zm46IW0Zlbx9Q8uwEnD8WXL8SC14=";
 
   ldflags = [
     "-w"
