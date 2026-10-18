From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidraw: 1.6.5 -> 1.6.6
Date: Sun, 18 Oct 2026 22:03:31 +0000
Message-ID: <575762.patch.9234e7d49fcf@nixpkgs.nixlore.dev>
In-Reply-To: <575762@nixpkgs.nixlore.dev>
References: <575762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575762/commits/9234e7d49fcff62648aa927eec423871e23854df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapidraw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 139b5f5f71a6..63f3645ce6df 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -44,16 +44,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rapidraw";
-  version = "1.6.5";
+  version = "1.6.6";
 
   src = fetchFromGitHub {
     owner = "CyberTimon";
     repo = "RapidRAW";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BqJW5nY3p85kFDBOonFrzEHbWOXuL6nbZbQIEaJATG4=";
+    hash = "sha256-b5QW+BPKs4Xk/ASnd+DjAVyC7OIWvNic665bwZjumxI=";
   };
 
-  cargoHash = "sha256-DaBEONa4mTxWNErPXfgtsr7l/uUncYqfrXCx3SNlooc=";
+  cargoHash = "sha256-lY+oboU1BSoXqWbVqHnql3RW7r/9BYnDtJuj+I1uwdM=";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
