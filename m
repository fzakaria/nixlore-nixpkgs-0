From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ogre: 14.6.3 -> 14.6.4
Date: Sun, 29 Nov 2026 18:02:34 +0000
Message-ID: <595154.patch.9d9b7950387a@nixpkgs.nixlore.dev>
In-Reply-To: <595154@nixpkgs.nixlore.dev>
References: <595154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595154/commits/9d9b7950387abb53d8b9b5ff5700f93148a97d82
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ogre/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
index 500d21c6ee6e..05bf4092a771 100644
--- a/pkgs/development/libraries/ogre/default.nix
+++ b/pkgs/development/libraries/ogre/default.nix
@@ -121,9 +121,9 @@ let
 in
 {
   ogre_14 = common {
-    version = "14.6.3";
-    hash = "sha256-zqo21ssiNojcin1VGi66hgKzhqCJpuAAh1s6ePO+Pps=";
-    # https://github.com/OGRECave/ogre/blob/v14.6.3/Components/Overlay/CMakeLists.txt
+    version = "14.6.4";
+    hash = "sha256-l82zpSl2Vg5YW5bv/ZxPtZVbfh2Vg3GtIk47FzOLSPw=";
+    # https://github.com/OGRECave/ogre/blob/v14.6.4/Components/Overlay/CMakeLists.txt
     imguiVersion = "1.92.9b";
     imguiHash = "sha256-IjW+qddzKu9jOj3QCGhkChVK2UOvwl493ffUIIn/ZVQ=";
   };
