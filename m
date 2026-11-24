From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidraw: 1.7.0 -> 1.7.1
Date: Tue, 24 Nov 2026 20:22:42 +0000
Message-ID: <592694.patch.18417aa26b0d@nixpkgs.nixlore.dev>
In-Reply-To: <592694@nixpkgs.nixlore.dev>
References: <592694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592694/commits/18417aa26b0dde53e7039d11cc7291cb34314d57
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2bb8e228527b6a46a18b1384f65f52966d7791e9)
---
 pkgs/by-name/ra/rapidraw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 63e45dff6b44..5ec14e8e98b6 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -46,16 +46,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rapidraw";
-  version = "1.7.0";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "CyberTimon";
     repo = "RapidRAW";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VysHU8f67u+eDBDUet4iK2t++MWhZAxrKI6o3x6HjL4=";
+    hash = "sha256-+C6L/1Yo7hqDw5dLso96UvjFUkt27R0+B6DwN/otnsk=";
   };
 
-  cargoHash = "sha256-ZwiVvHEFzpqJ/NfTrhAZn8KEkrfYWFlT71ThQWPL+xk=";
+  cargoHash = "sha256-EuR0faese+x90Pc4Fu4rsXc+zLeUdqZGnJuj8sRA2co=";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
