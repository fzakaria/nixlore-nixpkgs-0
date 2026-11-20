From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cloud-hypervisor: 54.1 -> 55.0
Date: Fri, 20 Nov 2026 14:18:22 +0000
Message-ID: <590877.patch.0d2ef92cadfc@nixpkgs.nixlore.dev>
In-Reply-To: <590877@nixpkgs.nixlore.dev>
References: <590877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590877/commits/0d2ef92cadfc4a11ab73e80e614f2eeddb5496b2
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-hypervisor/cloud-hypervisor/compare/v54.1...v55.0

Changelog: https://github.com/cloud-hypervisor/cloud-hypervisor/releases/tag/v55.0
---
 pkgs/by-name/cl/cloud-hypervisor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
index 87f5816f351d..24bb6254f2b9 100644
--- a/pkgs/by-name/cl/cloud-hypervisor/package.nix
+++ b/pkgs/by-name/cl/cloud-hypervisor/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cloud-hypervisor";
-  version = "54.1";
+  version = "55.0";
 
   src = fetchFromGitHub {
     owner = "cloud-hypervisor";
     repo = "cloud-hypervisor";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-y4EFkezXk5ktxczA9hc821Q49OdG2da2sSchzL+5xAQ=";
+    hash = "sha256-KqZkfyRfyujFsCOo8SGRsrHFfZR14DHi8b6Y6ZbMdck=";
   };
 
-  cargoHash = "sha256-wlMXBzWiw8XEdto2Z3a8Vk1LZUHbv0JqpWu9CCZsDkg=";
+  cargoHash = "sha256-oLn2l4v0tXwnYn0OjjWNTrGO4HSsiMfMrQ+mDbMGB4I=";
 
   separateDebugInfo = true;
 
