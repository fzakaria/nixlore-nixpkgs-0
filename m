From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] pretalx.plugins.media-ccc-de: 1.7.0 -> 1.8.0
Date: Sun, 30 Aug 2026 12:22:38 +0000
Message-ID: <557999.patch.85875c1b4a1b@nixpkgs.nixlore.dev>
In-Reply-To: <557999@nixpkgs.nixlore.dev>
References: <557999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557999/commits/85875c1b4a1b3a42931c9d038e5fbc06213a5025
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretalx/pretalx-media-ccc-de/compare/v1.7.0...v1.8.0
---
 pkgs/by-name/pr/pretalx/plugins/media-ccc-de.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretalx/plugins/media-ccc-de.nix b/pkgs/by-name/pr/pretalx/plugins/media-ccc-de.nix
index f50cd7304d2a..d63719bdaeb0 100644
--- a/pkgs/by-name/pr/pretalx/plugins/media-ccc-de.nix
+++ b/pkgs/by-name/pr/pretalx/plugins/media-ccc-de.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "pretalx-media-ccc-de";
-  version = "1.7.0";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretalx";
     repo = "pretalx-media-ccc-de";
     rev = "v${version}";
-    hash = "sha256-2a8AHP7G30K7Y8skmKnyoy/I9bpwgsUChf7s7G2nBZE=";
+    hash = "sha256-6yX6XoEX8bVQer3E6oH9Dm9A6Sz0x9O4p8uD0RpLPvk=";
   };
 
   build-system = [ setuptools ];
