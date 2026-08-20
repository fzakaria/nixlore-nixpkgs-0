From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] libosmocore: 1.13.1 -> 1.14.2
Date: Thu, 20 Aug 2026 20:01:25 +0000
Message-ID: <554801.patch.4d918c3bf9d9@nixpkgs.nixlore.dev>
In-Reply-To: <554801@nixpkgs.nixlore.dev>
References: <554801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554801/commits/4d918c3bf9d9079961ba67905abd313c90abe37e
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libosmocore/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libosmocore/package.nix b/pkgs/by-name/li/libosmocore/package.nix
index 53b75ca5fd3f..672a5a686a01 100644
--- a/pkgs/by-name/li/libosmocore/package.nix
+++ b/pkgs/by-name/li/libosmocore/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libosmocore";
-  version = "1.13.1";
+  version = "1.14.2";
 
   src = fetchFromGitHub {
     owner = "osmocom";
     repo = "libosmocore";
     rev = finalAttrs.version;
-    hash = "sha256-lHPpV3wmsJFzanMUF6dhhmKTVCIz5MOfqr8U23sm6eI=";
+    hash = "sha256-MPv1Jv3h+Bv6wFV6iTqIfQIuu6eeU/7vRCgLFEOJSvg=";
   };
 
   postPatch = ''
