From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioslimproto: 3.6.10 -> 3.6.12
Date: Tue, 08 Dec 2026 15:13:45 +0000
Message-ID: <599379.patch.9a5deeab4f21@nixpkgs.nixlore.dev>
In-Reply-To: <599379@nixpkgs.nixlore.dev>
References: <599379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599379/commits/9a5deeab4f212adfafc19391ea5f04d7afd66273
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioslimproto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioslimproto/default.nix b/pkgs/development/python-modules/aioslimproto/default.nix
index 45029cd20d7c..706944a2c09d 100644
--- a/pkgs/development/python-modules/aioslimproto/default.nix
+++ b/pkgs/development/python-modules/aioslimproto/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioslimproto";
-  version = "3.6.10";
+  version = "3.6.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "aioslimproto";
     tag = finalAttrs.version;
-    hash = "sha256-zFWof5F5q25ABMV3JjYeBNTLYIuUnPLAdWM5kxf8fOI=";
+    hash = "sha256-y7On/Qyunmey3S4v2FsuBD6rmTMapd7D+aTBgtkRXjM=";
   };
 
   nativeBuildInputs = [
