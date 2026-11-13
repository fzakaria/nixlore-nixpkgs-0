From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] tokscale: 4.0.4 -> 4.22.1
Date: Fri, 13 Nov 2026 14:39:14 +0000
Message-ID: <587711.patch.ef8dd27e1e41@nixpkgs.nixlore.dev>
In-Reply-To: <587711@nixpkgs.nixlore.dev>
References: <587711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587711/commits/ef8dd27e1e41e0e848bc0a5ceda1d95531021a96
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/junhoyeo/tokscale/releases/tag/v4.22.1

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/to/tokscale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tokscale/package.nix b/pkgs/by-name/to/tokscale/package.nix
index 2dc4ff0393bd..c5176c29ac3e 100644
--- a/pkgs/by-name/to/tokscale/package.nix
+++ b/pkgs/by-name/to/tokscale/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tokscale";
-  version = "4.0.4";
+  version = "4.22.1";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "junhoyeo";
     repo = "tokscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vFBIq7z0+bmMk2teDORrUVWrv7N3w1CsDrT2s85k6/U=";
+    hash = "sha256-H+f84Rev3i+aFnbqP4Ym99FhKURrskmo5C6iJdC1cPc=";
   };
 
-  cargoHash = "sha256-iXHriY+Kyn5pSx3uwouH2rkMBXkJX6zH5/xiFeCMqbQ=";
+  cargoHash = "sha256-+rhyQYELntvYmZ+c0BNrIuWRsKd5VxQ5Rw6FYq+pRf8=";
 
   nativeBuildInputs = [
     pkg-config
