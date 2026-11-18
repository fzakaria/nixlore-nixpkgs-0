From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stave: 0.0.3 -> 0.0.4
Date: Wed, 18 Nov 2026 20:37:38 +0000
Message-ID: <590060.patch.8897b2fb610d@nixpkgs.nixlore.dev>
In-Reply-To: <590060@nixpkgs.nixlore.dev>
References: <590060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590060/commits/8897b2fb610dbedcfe037b72d9b1894ef6120c9c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sufield/stave/blob/refs/tags/v0.0.4/CHANGELOG.md
---
 pkgs/by-name/st/stave/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/st/stave/package.nix b/pkgs/by-name/st/stave/package.nix
index 16f9c4af704f..c84a0af34d2b 100644
--- a/pkgs/by-name/st/stave/package.nix
+++ b/pkgs/by-name/st/stave/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "stave";
-  version = "0.0.3";
+  version = "0.0.4";
 
   __structuredAttrs = true;
 
@@ -16,17 +16,14 @@ buildGoModule (finalAttrs: {
     owner = "sufield";
     repo = "stave";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Lq3u5/M9jJl7KLWzu4LRsB1xTn9QjOB4SrlZoF3Ye40=";
+    hash = "sha256-GL6SCqBKHCWMJx1UsLpXUt9jEJK03FU/C7DwhJ8gM6c=";
   };
 
   vendorHash = null;
 
   ldflags = [
     "-s"
-    "-X=github.com/sufield/stave/internal/version.Version=v${finalAttrs.version}"
-    "-X=github.com/sufield/stave/internal/version.Commit=${finalAttrs.src.rev}"
-    "-X=github.com/sufield/stave/internal/version.Date=1970-01-01T00:00:00Z"
-    "-X=github.com/sufield/stave/internal/version.BuiltBy=nixpkgs"
+    "-X=github.com/sufield/stave/internal/version.String=${finalAttrs.version}"
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
