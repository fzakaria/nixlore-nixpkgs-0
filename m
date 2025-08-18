From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrkflw: 0.4.0 -> 0.7.0
Date: Mon, 18 Aug 2025 15:32:34 +0000
Message-ID: <434751.patch.91701f2b4fda@nixpkgs.nixlore.dev>
In-Reply-To: <434751@nixpkgs.nixlore.dev>
References: <434751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434751/commits/91701f2b4fda9327d964a8535d50d95627720e8b
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/bahdotsh/wrkflw/releases/tag/v0.7.0

changelog: https://github.com/bahdotsh/wrkflw/releases/tag/v0.6.0

changelog: https://github.com/bahdotsh/wrkflw/releases/tag/v0.5.0
---
 pkgs/by-name/wr/wrkflw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wr/wrkflw/package.nix b/pkgs/by-name/wr/wrkflw/package.nix
index c9171d2137ae..b165a9057258 100644
--- a/pkgs/by-name/wr/wrkflw/package.nix
+++ b/pkgs/by-name/wr/wrkflw/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wrkflw";
-  version = "0.4.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "bahdotsh";
     repo = "wrkflw";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-b2g6sY+YBZfD5D+fmbpz+hKZvKKwjCCuygxk2pyYaR8=";
+    hash = "sha256-J0FlGuISBpyiZNQSwQF/9YJncu67BKSC2Bq2S6F/vKQ=";
   };
 
-  cargoHash = "sha256-iCagvOIc1Gsox6yQDfOrSTXaM30Q93CwHZdDZOi4kK0=";
+  cargoHash = "sha256-8iYsHVc7WI94IKMECYs4v+68rG3Mc8Kto9dmGwQrkCU=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
