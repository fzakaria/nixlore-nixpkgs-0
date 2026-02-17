From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xray: 26.9.9 -> 26.10.29
Date: Tue, 17 Feb 2026 07:11:08 +0000
Message-ID: <491310.patch.4997a4652a8d@nixpkgs.nixlore.dev>
In-Reply-To: <491310@nixpkgs.nixlore.dev>
References: <491310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491310/commits/4997a4652a8d2af5cb871d985a33240605ffda2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xray/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xr/xray/package.nix b/pkgs/by-name/xr/xray/package.nix
index f399f2f30caa..f3b395b20b78 100644
--- a/pkgs/by-name/xr/xray/package.nix
+++ b/pkgs/by-name/xr/xray/package.nix
@@ -13,16 +13,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "xray";
-  version = "26.9.9";
+  version = "26.10.29";
 
   src = fetchFromGitHub {
     owner = "XTLS";
     repo = "Xray-core";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GqPEAgWM9Wx19uxMj0LGeOyHreLbU0IMSmalwLe/SIc=";
+    hash = "sha256-GvEmwgAFcVDi7Nt7jSoEj/39A9qZQexkqF02/3hHY9o=";
   };
 
-  vendorHash = "sha256-6Qa05hFdvfLlH8WQd426IU7MScmeevIgrgP5037pNek=";
+  vendorHash = "sha256-/WIfkQfxSV1ZcC6ATkIq2nNoIrlAy9dRiK8v/J0kd2M=";
 
   nativeBuildInputs = [ makeWrapper ];
 
