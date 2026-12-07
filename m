From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desync: 1.1.5 -> 1.2.0
Date: Mon, 07 Dec 2026 01:51:21 +0000
Message-ID: <598548.patch.f1bd12ffec37@nixpkgs.nixlore.dev>
In-Reply-To: <598548@nixpkgs.nixlore.dev>
References: <598548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598548/commits/f1bd12ffec371b3db519871b8c9a82476abbb147
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desync/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/desync/package.nix b/pkgs/by-name/de/desync/package.nix
index 3eaab33e083c..3dc4403b0eb2 100644
--- a/pkgs/by-name/de/desync/package.nix
+++ b/pkgs/by-name/de/desync/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "desync";
-  version = "1.1.5";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "folbricht";
     repo = "desync";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WPhxXHB4d+yGX/94GwEJa3HEYZhIq7ncDEMd+NeY7bQ=";
+    hash = "sha256-FSKOohEqpxe/3HfxxaoMN37SXfgYSKSQueOnVHy1Y5E=";
   };
 
-  vendorHash = "sha256-08LGC+N0NjUAjo9b5JhKNr46CuIXMz/erw2RPRU17xo=";
+  vendorHash = "sha256-gsUOg8CfvxcKFrBMgCc9UImbhyGiB/XCwK5QDri7hiM=";
 
   ldflags = [ "-X main.version=${finalAttrs.src.tag}" ];
 
