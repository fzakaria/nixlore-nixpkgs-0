From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darkman: 2.2.0 -> 2.3.1
Date: Mon, 12 Jan 2026 16:32:30 +0000
Message-ID: <479416.patch.aa29b3e6c952@nixpkgs.nixlore.dev>
In-Reply-To: <479416@nixpkgs.nixlore.dev>
References: <479416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479416/commits/aa29b3e6c9523179e7284698f2d2316aae3d544a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darkman/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/darkman/package.nix b/pkgs/by-name/da/darkman/package.nix
index f6453cef314c..f19f78a56f31 100644
--- a/pkgs/by-name/da/darkman/package.nix
+++ b/pkgs/by-name/da/darkman/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "darkman";
-  version = "2.2.0";
+  version = "2.3.1";
 
   src = fetchFromGitLab {
     owner = "WhyNotHugo";
     repo = "darkman";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Kpuuxxwn/huA5WwmnVGG0HowNBGyexDRpdUc3bNmB18=";
+    hash = "sha256-dQyFOdJbiijbAMWR63i2sMGuQAsJk8rmM/xnmYeWfOY=";
   };
 
   patches = [
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
       --replace-fail /usr/bin/darkman $out/bin/darkman
   '';
 
-  vendorHash = "sha256-QO+fz8m2rILKTokimf+v4x0lon5lZy7zC+5qjTMdcs0=";
+  vendorHash = "sha256-6wH2mE3pr4C4CoroNXd+OUjnOZ8xr7SrJfNCJX4t8Gs=";
   nativeBuildInputs = [ scdoc ];
 
   buildPhase = ''
