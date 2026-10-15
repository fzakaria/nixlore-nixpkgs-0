From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubescape: 4.0.15 -> 4.0.16
Date: Thu, 15 Oct 2026 07:29:26 +0000
Message-ID: <574317.patch.1e61f647a7b6@nixpkgs.nixlore.dev>
In-Reply-To: <574317@nixpkgs.nixlore.dev>
References: <574317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574317/commits/1e61f647a7b61763cdfa94a8fca9419d5da09895
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kubescape/kubescape/compare/v4.0.15...v4.0.16

Changelog: https://github.com/kubescape/kubescape/releases/tag/v4.0.16
---
 pkgs/by-name/ku/kubescape/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubescape/package.nix b/pkgs/by-name/ku/kubescape/package.nix
index 33e30bb943bb..c662dfa5d372 100644
--- a/pkgs/by-name/ku/kubescape/package.nix
+++ b/pkgs/by-name/ku/kubescape/package.nix
@@ -9,18 +9,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "kubescape";
-  version = "4.0.15";
+  version = "4.0.16";
 
   src = fetchFromGitHub {
     owner = "kubescape";
     repo = "kubescape";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4WQvIdUPkiN4buqFDJRzY2CHe6EfJcOv1tT2/IETilE=";
+    hash = "sha256-Cp1Or9lQrlE/8nlBfjhLUrqXibeH0rAsw/8niKfF7P8=";
     fetchSubmodules = true;
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-dpci0KYQBuUTgGdQ95rQqahX4TtkycJ3ZcEmQXrCLu0=";
+  vendorHash = "sha256-cjH5+tu0mGApQbhNz+JnrirflzBmpfPYTd32WxjpT+8=";
 
   subPackages = [ "." ];
 
