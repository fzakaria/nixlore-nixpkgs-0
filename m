From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sig: 0.1.4 -> 0.2.0
Date: Tue, 02 Sep 2025 16:34:32 +0000
Message-ID: <439618.patch.36440282cd1a@nixpkgs.nixlore.dev>
In-Reply-To: <439618@nixpkgs.nixlore.dev>
References: <439618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439618/commits/36440282cd1a17096966e167e49f30789f7b7cd0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sig/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sig/package.nix b/pkgs/by-name/si/sig/package.nix
index c2509b2adc83..66d2a19b6f7c 100644
--- a/pkgs/by-name/si/sig/package.nix
+++ b/pkgs/by-name/si/sig/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sig";
-  version = "0.1.4";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "ynqa";
     repo = "sig";
     rev = "v${version}";
-    hash = "sha256-685VBQ64B+IbSSyqtVXtOgs4wY85WZ/OceHL++v5ip4=";
+    hash = "sha256-5e2EMpozHbLgLFOhCmaMd5Wtc1Or+bnKgPqbK4E/smY=";
   };
 
-  cargoHash = "sha256-x4/vCFbC+kxhne4iRjuJy4L6QRpRKrJU3r+TPpDh4Pw=";
+  cargoHash = "sha256-bb5qXUAE0H3JmMgUhGRKH1rks8Eeh9fNCeIFfKvUXGo=";
 
   meta = {
     description = "Interactive grep (for streaming)";
