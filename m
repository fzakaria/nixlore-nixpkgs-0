From: "Andrew Prokhorenkov" <andrew.prokhorenkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] entire: 0.12.2 -> 0.13.1
Date: Fri, 06 Nov 2026 18:43:57 +0000
Message-ID: <584120.patch.5d8f0f08b388@nixpkgs.nixlore.dev>
In-Reply-To: <584120@nixpkgs.nixlore.dev>
References: <584120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584120/commits/5d8f0f08b3884b28c2184ef012270d2da49f6140
X-GitHub-Login: m0nhawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/entire/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/entire/package.nix b/pkgs/by-name/en/entire/package.nix
index b61ad3afbace..f4edd6d8b94b 100644
--- a/pkgs/by-name/en/entire/package.nix
+++ b/pkgs/by-name/en/entire/package.nix
@@ -11,16 +11,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "entire";
-  version = "0.12.2";
+  version = "0.13.1";
 
   src = fetchFromGitHub {
     owner = "entireio";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QIVsDXxQChrgRF6mMNL6gual8tRXBPwDIdx/vY03Wxw=";
+    hash = "sha256-Rtk4fXbXq2D3ls1gBHM8hddEbNRXrtadqfc/nMNhK8k=";
   };
 
-  vendorHash = "sha256-RU0ZSkwGk8bL4mkhnMDveNIW7JGwYwudT+ywmncuT2k=";
+  vendorHash = "sha256-p5d1SU5vCuPf1ETFFy4znU3PVGsdvoUFyM8O74ZChR4=";
 
   subPackages = [
     "cmd/entire"
