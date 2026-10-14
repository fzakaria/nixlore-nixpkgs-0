From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snis-assets: 2025-07-26 -> 2026-10-12
Date: Wed, 14 Oct 2026 08:55:24 +0000
Message-ID: <573946.patch.84a9ee13e13f@nixpkgs.nixlore.dev>
In-Reply-To: <573946@nixpkgs.nixlore.dev>
References: <573946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573946/commits/84a9ee13e13f2af3db89b9ef9b8bfb7f62744e72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snis-assets/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snis-assets/package.nix b/pkgs/by-name/sn/snis-assets/package.nix
index dc0ee2fe280e..90b048845bea 100644
--- a/pkgs/by-name/sn/snis-assets/package.nix
+++ b/pkgs/by-name/sn/snis-assets/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "snis_assets";
-  version = "2025-07-26";
+  version = "2026-10-12";
 
   src = fetchFromGitHub {
     owner = "marcin-serwin";
     repo = "snis-assets-snapshotter";
     tag = finalAttrs.version;
-    hash = "sha256-K/X66txXKpGtWPRtWXvKiVMYb6vGJtrv2CdHVuXbT8M=";
+    hash = "sha256-ygLMOtZ6z8HNW6Ct+oNlFq6t5gBr07fpa66UmqWBvh0=";
   };
 
   dontConfigure = true;
