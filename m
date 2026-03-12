From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [25.11] envoy: 1.36.2 -> 1.36.5
Date: Thu, 12 Mar 2026 23:44:00 +0000
Message-ID: <499409.patch.e287fb5fa254@nixpkgs.nixlore.dev>
In-Reply-To: <499409@nixpkgs.nixlore.dev>
References: <499409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499409/commits/e287fb5fa25462b619417ceb4fcc851f254945d2
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8934204212995a0f76e486e0b3a498c3f58978cd)
---
 pkgs/by-name/en/envoy/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
index 9611303664ab..e6a45917eabd 100644
--- a/pkgs/by-name/en/envoy/package.nix
+++ b/pkgs/by-name/en/envoy/package.nix
@@ -38,9 +38,9 @@ let
     # However, the version string is more useful for end-users.
     # These are contained in a attrset of their own to make it obvious that
     # people should update both.
-    version = "1.36.2";
-    rev = "dc2d3098ae5641555f15c71d5bb5ce0060a8015c";
-    hash = "sha256-ll7gn3y2dUW3kMtbUTjfi7ZTviE87S30ptiRlCPec9Q=";
+    version = "1.36.5";
+    rev = "41749943780b54b70b510b1b1a4805ae529e174a";
+    hash = "sha256-dT6ehfmW/huuyitqIlYAlEzUE6WrVA39sDKxatkZGaY=";
   };
 
   # these need to be updated for any changes to fetchAttrs
@@ -49,8 +49,8 @@ let
       depsHash
     else
       {
-        x86_64-linux = "sha256-cUpCkmJmFyd2mTImMKt5Cgi+A4bAWAXLYjJjMnV6haQ=";
-        aarch64-linux = "sha256-f1FbdFDunlF7uhCpkb5AqmKN5uimuKnFYBzXjIcRabk=";
+        x86_64-linux = "sha256-G4IFhSfWKWj8FrYPYphBToWoFUFuikzVLwlbMG2WsBM=";
+        aarch64-linux = "sha256-k/SuT7Vnj6GHRzv5ZxSlyF0ZHW7a2bl+ezh0QQ45S8c=";
       }
       .${stdenv.system} or (throw "unsupported system ${stdenv.system}");
 
