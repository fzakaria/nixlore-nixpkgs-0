From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cloud-hypervisor: 53.0 -> 53.1
Date: Thu, 12 Nov 2026 15:18:05 +0000
Message-ID: <587233.patch.e844fff427bb@nixpkgs.nixlore.dev>
In-Reply-To: <587233@nixpkgs.nixlore.dev>
References: <587233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587233/commits/e844fff427bbb1915c6082a83f45fd201d642a19
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-hypervisor/cloud-hypervisor/compare/v53.0...v53.1

Changelog: https://github.com/cloud-hypervisor/cloud-hypervisor/releases/tag/v53.1

Assisted-By: nix-update cloud-hypervisor --version-regex "v(53.[0-9]+)" --commit
---
 pkgs/by-name/cl/cloud-hypervisor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
index 064a1c91e8b4..64eff8e2ab3c 100644
--- a/pkgs/by-name/cl/cloud-hypervisor/package.nix
+++ b/pkgs/by-name/cl/cloud-hypervisor/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cloud-hypervisor";
-  version = "53.0";
+  version = "53.1";
 
   src = fetchFromGitHub {
     owner = "cloud-hypervisor";
     repo = "cloud-hypervisor";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-fPTGf8bAITDA8QwllWbbGXA7tJ6p/SxRDfcBQVRvCTI=";
+    hash = "sha256-4M4d2v49oPrdOsuYUqQZ4DdXBygmY+q8dqbpWjvH71k=";
   };
 
-  cargoHash = "sha256-+RbW/9ap/69MyODUk/bHBlH6ZuqYYIyKaarYSMQ2G7w=";
+  cargoHash = "sha256-QPbGy39LeL/ZLZZt1JHeo1fyMsd1QwSECYG7Aicgu1g=";
 
   separateDebugInfo = true;
 
