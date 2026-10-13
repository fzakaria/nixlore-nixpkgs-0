From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsimplecal: 2.5.3 -> 2.5.4
Date: Tue, 13 Oct 2026 01:29:11 +0000
Message-ID: <573442.patch.71f5a84777bb@nixpkgs.nixlore.dev>
In-Reply-To: <573442@nixpkgs.nixlore.dev>
References: <573442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573442/commits/71f5a84777bbc5b75edf2ccf38cf7bd2e1b5097e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsimplecal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gs/gsimplecal/package.nix b/pkgs/by-name/gs/gsimplecal/package.nix
index fbbc78f22786..4f74adc7555a 100644
--- a/pkgs/by-name/gs/gsimplecal/package.nix
+++ b/pkgs/by-name/gs/gsimplecal/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gsimplecal";
-  version = "2.5.3";
+  version = "2.5.4";
 
   src = fetchFromGitHub {
     owner = "dmedvinsky";
     repo = "gsimplecal";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Ev7cSs1DUmJ2RKMokMP87YDqrqtWhmq0zIpLerSCI+0=";
+    sha256 = "sha256-am3QF6tLq9yBpN4Ia826SRaWaKCkHJgqOOO/+/9WjfA=";
   };
 
   postPatch = ''
