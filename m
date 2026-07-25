From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flow-state: 1.0.3 -> 1.0.6
Date: Sat, 25 Jul 2026 04:25:45 +0000
Message-ID: <545489.patch.895ff067769a@nixpkgs.nixlore.dev>
In-Reply-To: <545489@nixpkgs.nixlore.dev>
References: <545489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545489/commits/895ff067769a9f83bb9ee29b1b257b3de75442a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flow-state/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flow-state/package.nix b/pkgs/by-name/fl/flow-state/package.nix
index 25e5d59ed8db..75dda401b33c 100644
--- a/pkgs/by-name/fl/flow-state/package.nix
+++ b/pkgs/by-name/fl/flow-state/package.nix
@@ -5,16 +5,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "flow_state";
-  version = "1.0.3";
+  version = "1.0.6";
 
   src = fetchFromGitHub {
     owner = "Stan-breaks";
     repo = "flow_state";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7j8W370lr/QaLL+T7N/2SlcrPe+dTW5zlNPL7+U/Vog=";
+    hash = "sha256-xi/4vjLwpobElS5gfJKcAekItoY23p7UoMBxmGcOT0E=";
   };
 
-  cargoHash = "sha256-IY4Kd43zLIGRjQbkeZddl6ayRv997HuSKV1DKI8Z6BY=";
+  cargoHash = "sha256-Sg8fxKdoZQpXR3TMY5q2b0bu4/Lqa67HqmQktdCcJK0=";
 
   meta = {
     description = "Terminal-based habit tracker designed for neurodivergent users";
