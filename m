From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pingouin: 0.6.1 -> 0.7.0
Date: Mon, 05 Oct 2026 23:28:54 +0000
Message-ID: <570667.patch.3f937f19f2fd@nixpkgs.nixlore.dev>
In-Reply-To: <570667@nixpkgs.nixlore.dev>
References: <570667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570667/commits/3f937f19f2fd5bc3f7ec499916e55903257028f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pingouin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pingouin/default.nix b/pkgs/development/python-modules/pingouin/default.nix
index 1eee74083fac..3ef7aa5af68e 100644
--- a/pkgs/development/python-modules/pingouin/default.nix
+++ b/pkgs/development/python-modules/pingouin/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pingouin";
-  version = "0.6.1";
+  version = "0.7.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
     owner = "raphaelvallat";
     repo = "pingouin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-22nVAw6qbYwumwVJr/ZZD2HSpgD+9onnMe/hULjQHZI=";
+    hash = "sha256-KBRGJm3ny6jBvGkjAqsAHsDhkPJkOXTyboQe50df45Q=";
   };
 
   build-system = [
