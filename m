From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcacard: 2.8.1 -> 2.8.2
Date: Thu, 29 Jan 2026 13:47:22 +0000
Message-ID: <485047.patch.5be987cef067@nixpkgs.nixlore.dev>
In-Reply-To: <485047@nixpkgs.nixlore.dev>
References: <485047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485047/commits/5be987cef06793505426e3e6fbdc6a278259d618
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcacard/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcacard/package.nix b/pkgs/by-name/li/libcacard/package.nix
index fd58f9587186..e2dbe37f7620 100644
--- a/pkgs/by-name/li/libcacard/package.nix
+++ b/pkgs/by-name/li/libcacard/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcacard";
-  version = "2.8.1";
+  version = "2.8.2";
 
   src = fetchurl {
     url = "https://www.spice-space.org/download/libcacard/libcacard-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-+79N6Mt9tb3/XstnL/Db5pOfufNEuQDVG6YpUymjMuc=";
+    sha256 = "sha256-Rfwopv88ejWdREgTLKGQ8KnHYFQMRF26RZeltx3kD2g=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
