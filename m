From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] pretalx.plugins.pages: 1.8.0 -> 1.9.0
Date: Sat, 18 Apr 2026 18:20:25 +0000
Message-ID: <511199.patch.3a9fa0698992@nixpkgs.nixlore.dev>
In-Reply-To: <511199@nixpkgs.nixlore.dev>
References: <511199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511199/commits/3a9fa06989921b5fd57403f8f4c88e71ff30ec00
X-GitHub-Login: svenpol08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretalx/pretalx-pages/compare/v1.8.0...v1.9.0
---
 pkgs/by-name/pr/pretalx/plugins/pages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretalx/plugins/pages.nix b/pkgs/by-name/pr/pretalx/plugins/pages.nix
index 39df7b787153..ae076d654b04 100644
--- a/pkgs/by-name/pr/pretalx/plugins/pages.nix
+++ b/pkgs/by-name/pr/pretalx/plugins/pages.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "pretalx-pages";
-  version = "1.8.0";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretalx";
     repo = "pretalx-pages";
     tag = "v${version}";
-    hash = "sha256-iRmDYjq08UkA/2pyUUK/DUuNbLNn/KSNQGiU1o1gTWw=";
+    hash = "sha256-2xrkUxOXLR8ccdpkTpDQOV75vkPzkKqodTGf9aqVU0Q=";
   };
 
   build-system = [ setuptools ];
