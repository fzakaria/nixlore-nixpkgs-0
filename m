From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zond: 0.18.0 -> 0.19.0
Date: Thu, 01 Oct 2026 18:34:19 +0000
Message-ID: <569118.patch.f028f9f0dd6f@nixpkgs.nixlore.dev>
In-Reply-To: <569118@nixpkgs.nixlore.dev>
References: <569118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569118/commits/f028f9f0dd6f173f5bda40efaf9a7a6fae872f76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zond/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zo/zond/package.nix b/pkgs/by-name/zo/zond/package.nix
index 658402bceb4b..7ae737258d41 100644
--- a/pkgs/by-name/zo/zond/package.nix
+++ b/pkgs/by-name/zo/zond/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zond";
-  version = "0.18.0";
+  version = "0.19.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "zond-rs";
     repo = "zond";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-onWvfTPc7GBH/mN5HPz5mIAOJFUi2l45Z2dXD0ea1xg=";
+    hash = "sha256-diVKZ8Es3TqdR8U7ZtJvEFc/6izWRDwFnq4jo0nMdo8=";
   };
 
-  cargoHash = "sha256-V2+7//z64mKODelryd2SEWJLrQoxPsNOT6vFBV1Yl7c=";
+  cargoHash = "sha256-A535727DTdBuNnXYm5xCzGauQ1agUTJkF/z7+bjXcpU=";
 
   nativeBuildInputs = [ pkg-config ];
 
