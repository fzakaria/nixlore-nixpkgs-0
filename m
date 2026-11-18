From: "Ilia Maslakov" <il.smind@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bluerig: enable structured attributes
Date: Wed, 18 Nov 2026 18:37:03 +0000
Message-ID: <590022.patch.1539e725ab57@nixpkgs.nixlore.dev>
In-Reply-To: <590022@nixpkgs.nixlore.dev>
References: <590022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590022/commits/1539e725ab579f362fe1556e222190fffeb33213
X-GitHub-Login: ilia-maslakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ilia Maslakov <il.smind@gmail.com>
---
 pkgs/by-name/bl/bluerig/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bl/bluerig/package.nix b/pkgs/by-name/bl/bluerig/package.nix
index ab2be98db1ae..5cef45f199fa 100644
--- a/pkgs/by-name/bl/bluerig/package.nix
+++ b/pkgs/by-name/bl/bluerig/package.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   # These libraries are loaded with g_module_open rather than linked.
   postPatch = ''
