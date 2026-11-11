From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-hypervisor: 54.0 -> 54.1
Date: Wed, 11 Nov 2026 21:40:28 +0000
Message-ID: <586917.patch.9e7f8db728b7@nixpkgs.nixlore.dev>
In-Reply-To: <586917@nixpkgs.nixlore.dev>
References: <586917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586917/commits/9e7f8db728b70436c8b9025b3d7509297af291b6
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-hypervisor/cloud-hypervisor/compare/v54.0...v54.1

Changelog: https://github.com/cloud-hypervisor/cloud-hypervisor/releases/tag/v54.1
---
 pkgs/by-name/cl/cloud-hypervisor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
index eb4f83a28f40..87f5816f351d 100644
--- a/pkgs/by-name/cl/cloud-hypervisor/package.nix
+++ b/pkgs/by-name/cl/cloud-hypervisor/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cloud-hypervisor";
-  version = "54.0";
+  version = "54.1";
 
   src = fetchFromGitHub {
     owner = "cloud-hypervisor";
     repo = "cloud-hypervisor";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-fhOFE82d6GWaR1/jeCNKHAcFgEc83+Gn9xF/czQFp0E=";
+    hash = "sha256-y4EFkezXk5ktxczA9hc821Q49OdG2da2sSchzL+5xAQ=";
   };
 
-  cargoHash = "sha256-t4x5FaOuUUG98TqTjumdisizTDcdueOh4da2kj7wUDo=";
+  cargoHash = "sha256-wlMXBzWiw8XEdto2Z3a8Vk1LZUHbv0JqpWu9CCZsDkg=";
 
   separateDebugInfo = true;
 
