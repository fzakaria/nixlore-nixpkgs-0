From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.segments: 2.2.1 -> 2.3.0
Date: Fri, 29 Aug 2025 20:06:13 +0000
Message-ID: <438367.patch.9a2f99bcf063@nixpkgs.nixlore.dev>
In-Reply-To: <438367@nixpkgs.nixlore.dev>
References: <438367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438367/commits/9a2f99bcf063ab7c0924a850a41ca3ec8e9696ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/segments/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/segments/default.nix b/pkgs/development/python-modules/segments/default.nix
index 2430355860a0..94063cfdcaf9 100644
--- a/pkgs/development/python-modules/segments/default.nix
+++ b/pkgs/development/python-modules/segments/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "segments";
-  version = "2.2.1";
+  version = "2.3.0";
   pyproject = true;
   disabled = isPy27;
 
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "cldf";
     repo = "segments";
     rev = "v${version}";
-    sha256 = "sha256-Z9AQnsK/0HUCZDzdpQKNfSBWxfAOjWNBytcfI6yBY84=";
+    sha256 = "sha256-5VgjaWeinXimpoCBhKBvVOmvcCIWrOqYMQegVDGJAKo=";
   };
 
   nativeBuildInputs = [ setuptools ];
