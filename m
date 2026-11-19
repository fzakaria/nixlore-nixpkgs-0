From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iroh-relay: 1.4.1 -> 1.6.0
Date: Thu, 19 Nov 2026 07:53:24 +0000
Message-ID: <590270.patch.41a2d2067d9a@nixpkgs.nixlore.dev>
In-Reply-To: <590270@nixpkgs.nixlore.dev>
References: <590270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590270/commits/41a2d2067d9a30cb3ba7ea975e47ee35c3281af9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/iroh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/iroh/default.nix b/pkgs/tools/networking/iroh/default.nix
index 3a51b237e0cb..fd22edda71a6 100644
--- a/pkgs/tools/networking/iroh/default.nix
+++ b/pkgs/tools/networking/iroh/default.nix
@@ -12,16 +12,16 @@ let
     }:
     rustPlatform.buildRustPackage rec {
       pname = name;
-      version = "1.4.1";
+      version = "1.6.0";
 
       src = fetchFromGitHub {
         owner = "n0-computer";
         repo = "iroh";
         rev = "v${version}";
-        hash = "sha256-9DuN44SKqVePErWDJ3ELwgwvDbVkKG6wZTFNsipCaVA=";
+        hash = "sha256-5XtBjJhAUIjvFe2ggfodUAqKEEu90YToFhaQ061WBNc=";
       };
 
-      cargoHash = "sha256-j6+ewPmutDpxm1ESjvMu2l61ijmbla2W/n/tqJcGQJU=";
+      cargoHash = "sha256-N7cdRZOL8e1609FYIKru8YQxtNLUfdLIxz2kicULYkA=";
 
       buildFeatures = cargoFeatures;
       cargoBuildFlags = [
