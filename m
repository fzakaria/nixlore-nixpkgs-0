From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zeekscript: 1.3.2-75 -> 1.3.3
Date: Thu, 02 Apr 2026 15:07:21 +0000
Message-ID: <506036.patch.518be0fe7096@nixpkgs.nixlore.dev>
In-Reply-To: <506036@nixpkgs.nixlore.dev>
References: <506036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506036/commits/518be0fe709660efbad4dd51c9f83c1a145a7b40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zeek/zeekscript/blob/065edacf0321dd9a0cdd64285b93dec954bf448e/CHANGES
---
 pkgs/by-name/ze/zeekscript/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zeekscript/package.nix b/pkgs/by-name/ze/zeekscript/package.nix
index e981c76da634..661cda3bcba6 100644
--- a/pkgs/by-name/ze/zeekscript/package.nix
+++ b/pkgs/by-name/ze/zeekscript/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "zeekscript";
-  version = "1.3.2-75";
+  version = "1.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zeek";
     repo = "zeekscript";
-    rev = "74591d35d6e9fbb805d2af738032c05b31d3c93a";
-    hash = "sha256-VAcbrzRIKdPC3q7U+ze7d3lVwDessHVL9orNYKzLovs=";
+    rev = "065edacf0321dd9a0cdd64285b93dec954bf448e";
+    hash = "sha256-uNVmY+yJy/4H/zRGqg68Pop2TcwZgsrT46cdx3bhKIo=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
