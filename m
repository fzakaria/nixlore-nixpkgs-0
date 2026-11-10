From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ogre: 14.6.2 -> 14.6.3
Date: Tue, 10 Nov 2026 23:46:46 +0000
Message-ID: <586474.patch.451a280c7db8@nixpkgs.nixlore.dev>
In-Reply-To: <586474@nixpkgs.nixlore.dev>
References: <586474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586474/commits/451a280c7db8cb34681752648836d3933c0af3ae
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ogre/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
index 024e3735d1d1..500d21c6ee6e 100644
--- a/pkgs/development/libraries/ogre/default.nix
+++ b/pkgs/development/libraries/ogre/default.nix
@@ -121,9 +121,9 @@ let
 in
 {
   ogre_14 = common {
-    version = "14.6.2";
-    hash = "sha256-dISKCvFDACkD/aiYsAWNIle8aQz43Kb1dy0N58HXZw8=";
-    # https://github.com/OGRECave/ogre/blob/v14.6.2/Components/Overlay/CMakeLists.txt
+    version = "14.6.3";
+    hash = "sha256-zqo21ssiNojcin1VGi66hgKzhqCJpuAAh1s6ePO+Pps=";
+    # https://github.com/OGRECave/ogre/blob/v14.6.3/Components/Overlay/CMakeLists.txt
     imguiVersion = "1.92.9b";
     imguiHash = "sha256-IjW+qddzKu9jOj3QCGhkChVK2UOvwl493ffUIIn/ZVQ=";
   };
