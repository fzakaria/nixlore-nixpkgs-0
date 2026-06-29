From: "ReStranger" <restranger@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pi-coding-agent: Give the opportunity to override PI_SKIP_VERSION_CHECK and PI_TELEMETRY
Date: Mon, 29 Jun 2026 16:49:39 +0000
Message-ID: <536724.patch.2fca2b080b82@nixpkgs.nixlore.dev>
In-Reply-To: <536724@nixpkgs.nixlore.dev>
References: <536724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536724/commits/2fca2b080b824d17dcfd1b363eb8fbac714d3d3a
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index 4cbfa17150b7..351efea2e9f7 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -83,8 +83,8 @@ buildNpmPackage (finalAttrs: {
         fd
       ]
     } \
-      --set PI_SKIP_VERSION_CHECK 1 \
-      --set PI_TELEMETRY 0
+      --set-default PI_SKIP_VERSION_CHECK 1 \
+      --set-default PI_TELEMETRY 0
   '';
 
   doInstallCheck = true;
