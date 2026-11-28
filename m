From: "Walter McKelvie" <walt@mckelvie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildMozillaMach: allow unsigned addons and sideloading by default
Date: Sat, 28 Nov 2026 01:27:42 +0000
Message-ID: <594417.patch.3d57a55b9571@nixpkgs.nixlore.dev>
In-Reply-To: <594417@nixpkgs.nixlore.dev>
References: <594417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594417/commits/3d57a55b95713dc55b2c307b78f9a8a28b745e36
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-mozilla-mach/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 47d017620a88..c02658417aec 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -137,8 +137,8 @@ in
   # Build configuration
 
   ## Addon signing/sideloading
-  enableAddonSigning ? true,
-  enableAddonSideload ? false,
+  enableAddonSigning ? false,
+  enableAddonSideload ? true,
 
   ## Optimizations
   enableRustSimd ? true,
