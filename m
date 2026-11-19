From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] routedns: 1.0.1 -> 1.0.4
Date: Thu, 19 Nov 2026 07:17:04 +0000
Message-ID: <590260.patch.b7c8eccfc1e3@nixpkgs.nixlore.dev>
In-Reply-To: <590260@nixpkgs.nixlore.dev>
References: <590260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590260/commits/b7c8eccfc1e3929b6bc1032cc706f1662d43bf8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/routedns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/routedns/package.nix b/pkgs/by-name/ro/routedns/package.nix
index 85d24dfced3c..a236892550b2 100644
--- a/pkgs/by-name/ro/routedns/package.nix
+++ b/pkgs/by-name/ro/routedns/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "routedns";
-  version = "1.0.1";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "folbricht";
     repo = "routedns";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-hutpyaFdtHlBcADDAghnYl9IgQ986OTc1y6Tv+vcV+Y=";
+    hash = "sha256-Mx7qbGp1K7ErStlivD+/24qU7QLNk52QJdmQvUQo7Gw=";
   };
 
-  vendorHash = "sha256-25UOMNZGUstFBhdx9/ROe42Pp/ReHiwFRZF4YlyzcZg=";
+  vendorHash = "sha256-8yMzPHU/Xmx+fVmTTFx+A70UT9KnfOUYUMIZ570Elyg=";
 
   subPackages = [ "./cmd/routedns" ];
 
