From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-cmd: 1.0.3 -> 1.0.4
Date: Mon, 23 Nov 2026 13:58:48 +0000
Message-ID: <592137.patch.37a768f28623@nixpkgs.nixlore.dev>
In-Reply-To: <592137@nixpkgs.nixlore.dev>
References: <592137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592137/commits/37a768f28623005d332edad78035ee636ca4f98c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obs-cmd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ob/obs-cmd/package.nix b/pkgs/by-name/ob/obs-cmd/package.nix
index dc4f3f9142be..d940fe569e17 100644
--- a/pkgs/by-name/ob/obs-cmd/package.nix
+++ b/pkgs/by-name/ob/obs-cmd/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "obs-cmd";
-  version = "1.0.3";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "grigio";
     repo = "obs-cmd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Yqj3G9oZeQdJjTWtkZtGkJYxLdxQ7i0CWZT04/Q3i6o=";
+    hash = "sha256-5WnlaCOm3ttZ0+xNCuR9AfiNytDnz1j+HcgGUZBYzqM=";
   };
 
-  cargoHash = "sha256-rfC67Uht+SKK7vqavhqZVhl5MdmkvTBniLk6lg32uCI=";
+  cargoHash = "sha256-qOZoHzymPvbOIhIQz1TuH7wKHsL2ZJjJcnqYb3Roxrc=";
 
   meta = {
     description = "Minimal CLI to control OBS Studio via obs-websocket";
