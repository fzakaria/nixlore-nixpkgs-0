From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsimplecal: 2.5.2 -> 2.5.3
Date: Sat, 19 Sep 2026 02:31:32 +0000
Message-ID: <564765.patch.fbecd4a58ebc@nixpkgs.nixlore.dev>
In-Reply-To: <564765@nixpkgs.nixlore.dev>
References: <564765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564765/commits/fbecd4a58ebce42710edf77801ced2513e091198
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsimplecal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gs/gsimplecal/package.nix b/pkgs/by-name/gs/gsimplecal/package.nix
index 470d3d692631..fbbc78f22786 100644
--- a/pkgs/by-name/gs/gsimplecal/package.nix
+++ b/pkgs/by-name/gs/gsimplecal/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gsimplecal";
-  version = "2.5.2";
+  version = "2.5.3";
 
   src = fetchFromGitHub {
     owner = "dmedvinsky";
     repo = "gsimplecal";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-OaXZ/ch/Os6oi6V75Sy+QHeIGolwtieecFuLy4998yc=";
+    sha256 = "sha256-Ev7cSs1DUmJ2RKMokMP87YDqrqtWhmq0zIpLerSCI+0=";
   };
 
   postPatch = ''
