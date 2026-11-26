From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atmos: 1.234.1 -> 1.235.0
Date: Thu, 26 Nov 2026 08:37:00 +0000
Message-ID: <593493.patch.0a642c575dd6@nixpkgs.nixlore.dev>
In-Reply-To: <593493@nixpkgs.nixlore.dev>
References: <593493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593493/commits/0a642c575dd636f64a4b2323faa3124070771b9d
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloudposse/atmos/compare/v1.234.1...v1.235.0

Changelog: https://github.com/cloudposse/atmos/releases/tag/v1.235.0
---
 pkgs/by-name/at/atmos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atmos/package.nix b/pkgs/by-name/at/atmos/package.nix
index e530c136791c..d4daa7e91603 100644
--- a/pkgs/by-name/at/atmos/package.nix
+++ b/pkgs/by-name/at/atmos/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "atmos";
-  version = "1.234.1";
+  version = "1.235.0";
 
   src = fetchFromGitHub {
     owner = "cloudposse";
     repo = "atmos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y/ZKZv0RB4XDyCGPHEymx30x3KYEz+bL3gSx1Q9Iqew=";
+    hash = "sha256-u5Vl6v0xFd/MrBS+2Jw5mbUGAXFGPdVaD8JmEn3f1js=";
   };
 
-  vendorHash = "sha256-09f8jN52q2Oc6FHErG8KDOYuy3y4QFZOn7+q1HP0gxc=";
+  vendorHash = "sha256-GBgLhRKTJdRtfdxZCKAcT0IUSjRHQKh//l5j7qe/kL8=";
 
   proxyVendor = true;
 
