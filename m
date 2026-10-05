From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flux9s: 1.0.5 -> 1.2.0
Date: Mon, 05 Oct 2026 02:03:56 +0000
Message-ID: <570352.patch.58d37854b234@nixpkgs.nixlore.dev>
In-Reply-To: <570352@nixpkgs.nixlore.dev>
References: <570352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570352/commits/58d37854b234d8cd06ae1f9711445480cabbf15f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flux9s/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flux9s/package.nix b/pkgs/by-name/fl/flux9s/package.nix
index d03f166f9c5d..862bfc08b064 100644
--- a/pkgs/by-name/fl/flux9s/package.nix
+++ b/pkgs/by-name/fl/flux9s/package.nix
@@ -9,17 +9,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "flux9s";
-  version = "1.0.5";
+  version = "1.2.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dgunzy";
     repo = "flux9s";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Fue1f/I10Jtrfa2AwiC6fLHItF/KFQvLfM/Ukr3TVi4=";
+    hash = "sha256-G6kl8uNPL73KRwFo10UxCTgn7p8zgtyRkspwobbD7tI=";
   };
 
-  cargoHash = "sha256-sHK4Qrl8y0B3QpGIqgdjbn7DqWozGSqFLI/tE38cQlw=";
+  cargoHash = "sha256-x4cL1iQTzSSM+wtPr9dP+Qa6/USYoGrEMpW+CpgMdAM=";
 
   nativeBuildInputs = [ pkg-config ];
 
