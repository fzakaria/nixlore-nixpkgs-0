From: "Luigi Maselli" <grigio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update to 0.31.0
Date: Wed, 21 Jan 2026 12:20:48 +0000
Message-ID: <482266.patch.058f87f5c2d4@nixpkgs.nixlore.dev>
In-Reply-To: <482266@nixpkgs.nixlore.dev>
References: <482266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482266/commits/058f87f5c2d45266fee9036620831ea0dd8cb9cd
X-GitHub-Login: grigio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obs-cmd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ob/obs-cmd/package.nix b/pkgs/by-name/ob/obs-cmd/package.nix
index a09fb90a91cc..f90f0181fc79 100644
--- a/pkgs/by-name/ob/obs-cmd/package.nix
+++ b/pkgs/by-name/ob/obs-cmd/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "obs-cmd";
-  version = "0.20.1";
+  version = "0.31.0";
 
   src = fetchFromGitHub {
     owner = "grigio";
     repo = "obs-cmd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-67kMAUwgrQcGipsbKo0kubkVJA4/T4nfqghEZlhnvHU=";
+    hash = "sha256-xjtNQZDgo7DIUsoH0PNHbsgE+FSXYnqWXpISdiRqTKw=";
   };
 
-  cargoHash = "sha256-t0R2QMmNpLgqmqLVL4hgEcqN0xIUIK3gIwxZxzkupbQ=";
+  cargoHash = "sha256-AMy/QrC4rTajbj4ODhUkjCItNRROOe+lmhCBvMF+DTH0=";
 
   meta = {
     description = "Minimal CLI to control OBS Studio via obs-websocket";
