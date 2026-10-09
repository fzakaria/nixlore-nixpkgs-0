From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mhost: 0.11.4 -> 0.12.1
Date: Fri, 09 Oct 2026 02:12:45 +0000
Message-ID: <571955.patch.0b67fe9dcab7@nixpkgs.nixlore.dev>
In-Reply-To: <571955@nixpkgs.nixlore.dev>
References: <571955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571955/commits/0b67fe9dcab7d085cdc36b6c363039c8ee19aea5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mh/mhost/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mh/mhost/package.nix b/pkgs/by-name/mh/mhost/package.nix
index cf2e9e383537..b0d6962a54f0 100644
--- a/pkgs/by-name/mh/mhost/package.nix
+++ b/pkgs/by-name/mh/mhost/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mhost";
-  version = "0.11.4";
+  version = "0.12.1";
 
   src = fetchFromGitHub {
     owner = "lukaspustina";
     repo = "mhost";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-5LSgPFozTPItTLD1WVcLPGycjxjMOoY4U6eiD49hEdE=";
+    sha256 = "sha256-YOyJsjKpRTJrDIWiOJCuQnY9oTVsW9EFZxUkYBD7Fnc=";
   };
 
-  cargoHash = "sha256-PO4d1OosHhbFuPQSI8yZNaVQ2tAcFONAso+p+Qq8wTg=";
+  cargoHash = "sha256-IRWsWsjSUC8Coa5BarF/FlHlIVPqoniOdPlr9F9hKOI=";
 
   env.CARGO_CRATE_NAME = "mhost";
 
