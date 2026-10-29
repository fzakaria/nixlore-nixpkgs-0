From: "Channing He" <channinghey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komodo: 2.3.3 -> 2.3.4
Date: Thu, 29 Oct 2026 05:48:02 +0000
Message-ID: <580391.patch.9b3432f5afcf@nixpkgs.nixlore.dev>
In-Reply-To: <580391@nixpkgs.nixlore.dev>
References: <580391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580391/commits/9b3432f5afcfe9ece4abbe8b8003f17e8c39b5fb
X-GitHub-Login: ChanningHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/moghtech/komodo/compare/v2.3.3...v2.3.4

Changelog: https://github.com/moghtech/komodo/releases/tag/v2.3.4
---
 pkgs/by-name/ko/komodo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/komodo/package.nix b/pkgs/by-name/ko/komodo/package.nix
index 29a4533d0870..6a71b7972d26 100644
--- a/pkgs/by-name/ko/komodo/package.nix
+++ b/pkgs/by-name/ko/komodo/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "komodo";
-  version = "2.3.3";
+  version = "2.3.4";
 
   src = fetchFromGitHub {
     owner = "moghtech";
     repo = "komodo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AT3YIT/aB5ZqfWZqv2M6hDs7xPRBGlSsU/wI38ZttNw=";
+    hash = "sha256-HnxXeezxg6wC32i8VzR52CDXE9n2cPACXt1JaPDVHQc=";
   };
 
-  cargoHash = "sha256-btiCaK/Tw5shuRRzxqGSpNsqst+XQANNbSge702zSnY=";
+  cargoHash = "sha256-osXM1QQ4m8rF3MFgmM3IHUwS//r3GUeFi0xeziWGazg=";
 
   nativeBuildInputs = [ pkg-config ];
 
