From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.easy-floorplan: 3.2.0 -> 3.3.0
Date: Sun, 22 Nov 2026 21:59:12 +0000
Message-ID: <591874.patch.ceb0a29b20bf@nixpkgs.nixlore.dev>
In-Reply-To: <591874@nixpkgs.nixlore.dev>
References: <591874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591874/commits/ceb0a29b20bf209aa2be16853490125e6b983644
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/easy-floorplan/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix
index c09397dbabec..80c965827ea6 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "easy-floorplan";
-  version = "3.2.0";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "nicosandller";
     repo = "easy-floorplan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Rx7FiIufLGE5zRZFoCQPQByYzs4LvH6XZSKlMlsxlZ0=";
+    hash = "sha256-MF4nOPuvT1SaLgtHg5xDIjgZ+cdunb75u5KaKxVGAM8=";
   };
 
   npmDepsHash = "sha256-hY9YRAac/gr2iOQD5ionYKh1mCh4tgXGIpXjFPjcHeE=";
