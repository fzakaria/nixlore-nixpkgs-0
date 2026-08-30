From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pretalx.plugins.youtube: 2.6.0 -> 3.0.0
Date: Sun, 30 Aug 2026 12:22:43 +0000
Message-ID: <557999.patch.aaaf5424b559@nixpkgs.nixlore.dev>
In-Reply-To: <557999@nixpkgs.nixlore.dev>
References: <557999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557999/commits/aaaf5424b5596b1c3a7898cd65b941723da605cf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretalx/pretalx-youtube/compare/v2.6.0...v3.0.0
---
 pkgs/by-name/pr/pretalx/plugins/youtube.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretalx/plugins/youtube.nix b/pkgs/by-name/pr/pretalx/plugins/youtube.nix
index dd8a4f13adc1..618893cb9610 100644
--- a/pkgs/by-name/pr/pretalx/plugins/youtube.nix
+++ b/pkgs/by-name/pr/pretalx/plugins/youtube.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "pretalx-youtube";
-  version = "2.6.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretalx";
     repo = "pretalx-youtube";
     rev = "v${version}";
-    hash = "sha256-mudTB2qyCUkLwQsbbPiQuBeEscJQROdPWdjWmfOY7Vw=";
+    hash = "sha256-Vz09XXSLHEQkV1uUj8FVoA66u9b9yvbgu29a3unIkwY=";
   };
 
   build-system = [ setuptools ];
