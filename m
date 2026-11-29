From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lookapp: 0.7.5 -> 0.7.6
Date: Sun, 29 Nov 2026 12:28:24 +0000
Message-ID: <595014.patch.ccca6611bbd4@nixpkgs.nixlore.dev>
In-Reply-To: <595014@nixpkgs.nixlore.dev>
References: <595014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595014/commits/ccca6611bbd4b9b724393ea60fc8ea2c971fe436
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lookapp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lo/lookapp/package.nix b/pkgs/by-name/lo/lookapp/package.nix
index dc2175d342f0..3b99896b2170 100644
--- a/pkgs/by-name/lo/lookapp/package.nix
+++ b/pkgs/by-name/lo/lookapp/package.nix
@@ -26,7 +26,7 @@
 }:
 
 let
-  version = "0.7.5";
+  version = "0.7.6";
 
   meta = {
     description = "Keyboard-first, local-first desktop launcher";
@@ -62,13 +62,13 @@ let
       owner = "kunkka19xx";
       repo = "look";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-5qQAsNjgBkmhFgdNh40TLBWOcywu4wnE0cE4t2XFbQQ=";
+      hash = "sha256-aGd/+Z+e3qcTD9sj7bkSFtLNy4PoFLFhTj9nX1xNEJk=";
     };
 
     cargoRoot = "apps/linows";
     buildAndTestSubdir = "apps/linows/gpui";
 
-    cargoHash = "sha256-HjbaMHNkbCJNNT7HTBt/Wxv8HP1kb92HwPcb82PSq7U=";
+    cargoHash = "sha256-Cqo86OEU2nyiX9h4saaU0UZ+GShlKF+TWWy+S+PMpSQ=";
 
     # The workspace version lags the tag; a release takes it from here.
     env.LOOK_VERSION = finalAttrs.version;
@@ -133,7 +133,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/kunkka19xx/look/releases/download/v${finalAttrs.version}/Look-${finalAttrs.version}-macOS.zip";
-      hash = "sha256-IQOPEYVAaCvUodtKShW0CyteRTRXMxc3tEB7YcusAD0=";
+      hash = "sha256-agECStDNpAmGRVAN6+bBRItT8Y/pTYhqtOeDgLZrnFA=";
     };
 
     nativeBuildInputs = [ unzip ];
