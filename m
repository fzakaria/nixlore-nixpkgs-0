From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wyoming: 1.11.0 -> 1.12.0
Date: Mon, 07 Dec 2026 13:41:54 +0000
Message-ID: <598769.patch.98c6aab3b55f@nixpkgs.nixlore.dev>
In-Reply-To: <598769@nixpkgs.nixlore.dev>
References: <598769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598769/commits/98c6aab3b55f94be18787374eb420c8eab3c29b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wyoming/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wyoming/default.nix b/pkgs/development/python-modules/wyoming/default.nix
index e977608c071e..344279fde5a6 100644
--- a/pkgs/development/python-modules/wyoming/default.nix
+++ b/pkgs/development/python-modules/wyoming/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "wyoming";
-  version = "1.11.0";
+  version = "1.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OHF-Voice";
     repo = "wyoming";
     tag = "v${version}";
-    hash = "sha256-O4uhRdhenSYtSWVR45YPUnctgrCevsApeyUmSRe/XFM=";
+    hash = "sha256-VikknJfYzUgrOS0o5R/cZ2+mc/1uYTvxzmArGN6WgFk=";
   };
 
   build-system = [ setuptools ];
