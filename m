From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piv-agent: 0.24.0 -> 2.0.0
Date: Wed, 24 Jun 2026 08:38:44 +0000
Message-ID: <534856.patch.45c9747b1475@nixpkgs.nixlore.dev>
In-Reply-To: <534856@nixpkgs.nixlore.dev>
References: <534856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534856/commits/45c9747b1475e1b5a8c8ba618e3286081d238486
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piv-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/piv-agent/package.nix b/pkgs/by-name/pi/piv-agent/package.nix
index e9e136784319..e4ae33b1386d 100644
--- a/pkgs/by-name/pi/piv-agent/package.nix
+++ b/pkgs/by-name/pi/piv-agent/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "piv-agent";
-  version = "0.24.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "smlx";
     repo = "piv-agent";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-fFnUWV+q9M0QS84N59DKMVQ+uTG8adZaUi1fPipwF/U=";
+    hash = "sha256-j8u6/Hn6v2OMCTks6O/r4SpBoTvaOl/M7r6GYgECUpw=";
   };
 
-  vendorHash = "sha256-j8Sq8j99APyOmfgpqkaVTgawJ0ahToHQt71TMBoafm0=";
+  vendorHash = "sha256-RezpLJzSL6TfS60DJOdznLKLPUdFcqTBZBQxw5UWavM=";
 
   subPackages = [ "cmd/piv-agent" ];
 
