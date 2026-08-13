From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kpx: 1.13.0 -> 1.13.1
Date: Thu, 13 Aug 2026 07:50:45 +0000
Message-ID: <552169.patch.a918e97d41b9@nixpkgs.nixlore.dev>
In-Reply-To: <552169@nixpkgs.nixlore.dev>
References: <552169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552169/commits/a918e97d41b96dd2ff5ba7cb012b14723f57eca5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/momiji/kpx/compare/v1.13.0...v1.13.1

Changelog: https://github.com/momiji/kpx/blob/refs/tags/v1.13.1/CHANGELOG_old.md
---
 pkgs/by-name/kp/kpx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kp/kpx/package.nix b/pkgs/by-name/kp/kpx/package.nix
index fdada6f07c57..6a42c3ea6bc7 100644
--- a/pkgs/by-name/kp/kpx/package.nix
+++ b/pkgs/by-name/kp/kpx/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "kpx";
-  version = "1.13.0";
+  version = "1.13.1";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "momiji";
     repo = "kpx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D5SfWE/58L9G2miwx+hmcGCTCq6kHMOEnZ/4z0bMVzs=";
+    hash = "sha256-vsvSux1Gc9DvFnSPX06bfGuNc6Vj005pieQcS47qXDg=";
   };
 
   vendorHash = null;
