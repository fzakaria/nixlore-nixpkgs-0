From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silverbullet-cli: 2.6.1 -> 2.9.0
Date: Mon, 27 Jul 2026 02:59:07 +0000
Message-ID: <546148.patch.800892e76011@nixpkgs.nixlore.dev>
In-Reply-To: <546148@nixpkgs.nixlore.dev>
References: <546148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546148/commits/800892e7601141b5a891f3bd38873a7ea14844f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silverbullet-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/silverbullet-cli/package.nix b/pkgs/by-name/si/silverbullet-cli/package.nix
index 4c76da2d8c11..a59cd11b8000 100644
--- a/pkgs/by-name/si/silverbullet-cli/package.nix
+++ b/pkgs/by-name/si/silverbullet-cli/package.nix
@@ -6,17 +6,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "silverbullet-cli";
-  version = "2.6.1";
+  version = "2.9.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "silverbulletmd";
     repo = "silverbullet";
     rev = finalAttrs.version;
-    hash = "sha256-vHRLOYsFsQjpDu3mlbJxWq+P07JnHdO54myFb2Rm18s=";
+    hash = "sha256-XQ0OKkiQrrmwmdGXk3dcim/2qosenF3EG2lkglQQ/iY=";
   };
 
-  vendorHash = "sha256-SvMPyJbSVrj+lwXrNh2WEYNI41oqlzchFxCtXvIl4/4=";
+  vendorHash = "sha256-8zZlhVptJq8y3k2DBghJ0lPNcIcaZYkrxN67b6dNBPs=";
   subPackages = [ "cmd/cli" ];
 
   env.CGO_ENABLED = 0;
