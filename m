From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comrak: 1.0.0 -> 1.1.0
Date: Sat, 21 Nov 2026 10:41:09 +0000
Message-ID: <591237.patch.6da6fa51629c@nixpkgs.nixlore.dev>
In-Reply-To: <591237@nixpkgs.nixlore.dev>
References: <591237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591237/commits/6da6fa51629c15743197c0766ba5bd49d9b1bfb1
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kivikakk/comrak/compare/v1.0.0...v1.1.0

Changelog: https://github.com/kivikakk/comrak/blob/v1.1.0/CHANGELOG.md
---
 pkgs/by-name/co/comrak/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/comrak/package.nix b/pkgs/by-name/co/comrak/package.nix
index 0129b51e1692..7360f760bf3e 100644
--- a/pkgs/by-name/co/comrak/package.nix
+++ b/pkgs/by-name/co/comrak/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "comrak";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "kivikakk";
     repo = "comrak";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-N1VP7KcpLK/KEXoWpE/qUq2S0aPKxGOdoZYSwpFpQhM=";
+    sha256 = "sha256-8mXYkcPdMoLrxL4lTgofqkdI48YDfSfaGe/slVsnfw0=";
   };
 
-  cargoHash = "sha256-KhQFBv4RsKjfCNxGenWikNDcrPercNd5y8NAvBnS9LA=";
+  cargoHash = "sha256-GHo75qG6+a15/ue3NCUst7Snv7fd1NQshJ4T4eLSISU=";
 
   nativeBuildInputs = [ pkg-config ];
 
