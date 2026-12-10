From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.easy-floorplan: 3.3.0 -> 3.4.0
Date: Thu, 10 Dec 2026 17:00:10 +0000
Message-ID: <600420.patch.e63a1dd110a9@nixpkgs.nixlore.dev>
In-Reply-To: <600420@nixpkgs.nixlore.dev>
References: <600420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600420/commits/e63a1dd110a9bf89f5c74b4a02510b7048e494fd
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210170010.JP0cXBuPRxQkcalV5AHHzE--MejpgKPvFDgnf9rqTXA@z>

Diff: https://github.com/nicosandller/easy-floorplan/compare/v3.3.0...v3.4.0

Changelog: https://github.com/nicosandller/easy-floorplan/blob/v3.4.0/CHANGELOG.md
---
 .../custom-lovelace-modules/easy-floorplan/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix
index 80c965827ea6..97689707d78d 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "easy-floorplan";
-  version = "3.3.0";
+  version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "nicosandller";
     repo = "easy-floorplan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MF4nOPuvT1SaLgtHg5xDIjgZ+cdunb75u5KaKxVGAM8=";
+    hash = "sha256-Nvj0DcPXt5fJ3+jZS3TCBf4PRuvyP/Rbow808w8UZss=";
   };
 
   npmDepsHash = "sha256-hY9YRAac/gr2iOQD5ionYKh1mCh4tgXGIpXjFPjcHeE=";
