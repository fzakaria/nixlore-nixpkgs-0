From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asahi-nvram: 0.2.4 -> 0.2.5
Date: Wed, 24 Jun 2026 16:27:08 +0000
Message-ID: <535000.patch.a5369b7f7bdb@nixpkgs.nixlore.dev>
In-Reply-To: <535000@nixpkgs.nixlore.dev>
References: <535000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535000/commits/a5369b7f7bdb31613544137a3fbdcba9c505056a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asahi-nvram/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asahi-nvram/package.nix b/pkgs/by-name/as/asahi-nvram/package.nix
index a56331c4ec2f..cda8467c20c9 100644
--- a/pkgs/by-name/as/asahi-nvram/package.nix
+++ b/pkgs/by-name/as/asahi-nvram/package.nix
@@ -7,14 +7,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "asahi-nvram";
-  version = "0.2.4";
+  version = "0.2.5";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-wRlKTMzckygRkZoAT3ZDYnAF3owWEziAGNl4jteCf+A=";
+    hash = "sha256-qxjKCq8flKKRFd79LyoSNI1nMWeBDpFE0oVQOPDM3zE=";
   };
 
-  cargoHash = "sha256-Syc4QgKUJM37FW3JQqVNN9WEMFwCSoo/BaI55k2HFRY=";
+  cargoHash = "sha256-et7ZInot92GJobJu3motJK4QTDpvirQ2LWfJrPwuUXw=";
   cargoDepsName = finalAttrs.pname;
 
   passthru = {
