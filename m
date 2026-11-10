From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timoni: 0.36.0 -> 0.37.0
Date: Tue, 10 Nov 2026 03:34:33 +0000
Message-ID: <585893.patch.1b2b591bec73@nixpkgs.nixlore.dev>
In-Reply-To: <585893@nixpkgs.nixlore.dev>
References: <585893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585893/commits/1b2b591bec735ec09ba3a8ee22c5c37f981ccb68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timoni/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/timoni/package.nix b/pkgs/by-name/ti/timoni/package.nix
index e6fb1c697f3c..ed1f03d609e3 100644
--- a/pkgs/by-name/ti/timoni/package.nix
+++ b/pkgs/by-name/ti/timoni/package.nix
@@ -11,16 +11,16 @@
 # Requires Go 1.27; switch back to buildGoModule once the default is updated.
 buildGo127Module (finalAttrs: {
   pname = "timoni";
-  version = "0.36.0";
+  version = "0.37.0";
 
   src = fetchFromGitHub {
     owner = "stefanprodan";
     repo = "timoni";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Id0qPABQ94kCy6cVSkQC3AjqOJgFH2xVpYnT107dL+o=";
+    hash = "sha256-AO+o65cR697SlA742pzMP3RdVZi8hTNiaENUZhpgwvM=";
   };
 
-  vendorHash = "sha256-NJLFVjG8+FAxBEyuqjTWeUG7jyB1UN7zirl48q1xoDw=";
+  vendorHash = "sha256-iHZPXFFfuP5jsQP89cXiFGQ2Exucf2jqAG3xFogxs98=";
 
   subPackages = [ "cmd/timoni" ];
   nativeBuildInputs = [ installShellFiles ];
