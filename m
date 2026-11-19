From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kuttl: 0.28.0 -> 0.29.0
Date: Thu, 19 Nov 2026 12:58:52 +0000
Message-ID: <590453.patch.3354b7561f2d@nixpkgs.nixlore.dev>
In-Reply-To: <590453@nixpkgs.nixlore.dev>
References: <590453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590453/commits/3354b7561f2d57592bce76c195c1b8296d47cb73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kuttl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kuttl/package.nix b/pkgs/by-name/ku/kuttl/package.nix
index 14ba0a27f735..b651b26d587b 100644
--- a/pkgs/by-name/ku/kuttl/package.nix
+++ b/pkgs/by-name/ku/kuttl/package.nix
@@ -6,17 +6,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "kuttl";
-  version = "0.28.0";
+  version = "0.29.0";
   cli = "kubectl-kuttl";
 
   src = fetchFromGitHub {
     owner = "kudobuilder";
     repo = "kuttl";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-2BsEKR6qJD5GLASrOh1hPKR3RmoCRzS+h1H58c0zCgA=";
+    sha256 = "sha256-6hHlfmwd2YMkMoIgOyhv5slUKjUpb1ZiwF5It5aIOiU=";
   };
 
-  vendorHash = "sha256-fnjgSVefNqfjV5AU7fOWClkcxGv/jRW/iyaNjuXtJSA=";
+  vendorHash = "sha256-3PE5iq+3vVON8mBiUqUE9TU3iYijOSQbwDV7m/qRMf4=";
 
   subPackages = [ "cmd/kubectl-kuttl" ];
 
