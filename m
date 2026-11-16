From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libeduvpn-common: 5.0.3 -> 5.0.4
Date: Mon, 16 Nov 2026 01:51:17 +0000
Message-ID: <588846.patch.6f100ea25ec0@nixpkgs.nixlore.dev>
In-Reply-To: <588846@nixpkgs.nixlore.dev>
References: <588846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588846/commits/6f100ea25ec024efe9688a3cd311bae798a4da86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libeduvpn-common/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libeduvpn-common/package.nix b/pkgs/by-name/li/libeduvpn-common/package.nix
index 12869ebc0b3e..9bc1aaa7ea93 100644
--- a/pkgs/by-name/li/libeduvpn-common/package.nix
+++ b/pkgs/by-name/li/libeduvpn-common/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "libeduvpn-common";
-  version = "5.0.3";
+  version = "5.0.4";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ buildGoModule (finalAttrs: {
     owner = "eduVPN";
     repo = "eduvpn-common";
     tag = finalAttrs.version;
-    hash = "sha256-tJT0+ZCtiHOcWFBsIFuVocwGTDaj7fCK8B5eu+J1Y50=";
+    hash = "sha256-00Zr5WLm6tagwh0frW+wPthNGdTkwmFo3ebyf0syKfo=";
   };
 
-  vendorHash = "sha256-FoYK6f7AvkYf8PjI2JK0Jld/nFQ4Q5fulepqEhw3B4g=";
+  vendorHash = "sha256-IlvVaTGHrTBu5Oq1fGDwDpKuQHOHxSXj++2fDed3NSU=";
 
   buildPhase = ''
     runHook preBuild
