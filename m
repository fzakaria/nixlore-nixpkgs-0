From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verifpal: 0.52.0 -> 0.53.0
Date: Tue, 28 Jul 2026 18:51:19 +0000
Message-ID: <546786.patch.936a6fd763da@nixpkgs.nixlore.dev>
In-Reply-To: <546786@nixpkgs.nixlore.dev>
References: <546786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546786/commits/936a6fd763dade5a67ddf864676bfca5a4ffec8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verifpal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/verifpal/package.nix b/pkgs/by-name/ve/verifpal/package.nix
index cfe741c4f731..5cc54f145e89 100644
--- a/pkgs/by-name/ve/verifpal/package.nix
+++ b/pkgs/by-name/ve/verifpal/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "verifpal";
-  version = "0.52.0";
+  version = "0.53.0";
 
   src = fetchFromGitHub {
     owner = "symbolicsoft";
     repo = "verifpal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o59Pn5B1GW8fzSsUzaJaK1S/CWaYLLVpqIcQ0L5P1KA=";
+    hash = "sha256-8WOEGE/bvZ1eKOMPXdg2R+ESsYYld1BiDBNk3KrQJuU=";
   };
 
-  cargoHash = "sha256-BvaCEqxdY16oHb2jHsqu6mL4ZNtIhY4S+OnrqQ80Yhc=";
+  cargoHash = "sha256-kDskJRb5mGn0BoMAaw24twlexkSJavei7ncRZXDujvk=";
 
   meta = {
     homepage = "https://verifpal.com/";
