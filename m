From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proximity-sort: 1.3.0 -> 1.3.1
Date: Thu, 26 Nov 2026 00:42:34 +0000
Message-ID: <593367.patch.a580f898ed2b@nixpkgs.nixlore.dev>
In-Reply-To: <593367@nixpkgs.nixlore.dev>
References: <593367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593367/commits/a580f898ed2b7e4585f5839334ee493da7dc90dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proximity-sort/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proximity-sort/package.nix b/pkgs/by-name/pr/proximity-sort/package.nix
index 9ea62a000d03..204e7d59cb83 100644
--- a/pkgs/by-name/pr/proximity-sort/package.nix
+++ b/pkgs/by-name/pr/proximity-sort/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proximity-sort";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "jonhoo";
     repo = "proximity-sort";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-MRLQvspv6kjirljhAkk1KT+hPA4hdjA1b7RL9eEyglQ=";
+    hash = "sha256-IW+NWFLuRbtRWbb9Hoxwi4rQKICdxUJD70zCprq3fg4=";
   };
 
-  cargoHash = "sha256-rlxNvIYtVdWth5ZEdbmxOf3GKXIBpHnGDcSO883Ldjg=";
+  cargoHash = "sha256-jSjPbb7a/M6iRjhsvjbxrC0kpakHUnhBk996Np/Ashw=";
 
   meta = {
     description = "Simple command-line utility for sorting inputs by proximity to a path argument";
