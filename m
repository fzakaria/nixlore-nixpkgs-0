From: "Schahin Rouhanizadeh" <schahin@rouhanizadeh.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] biome: 2.4.6 -> 2.4.7
Date: Fri, 13 Mar 2026 19:35:55 +0000
Message-ID: <499653.patch.fc4b065e244f@nixpkgs.nixlore.dev>
In-Reply-To: <499653@nixpkgs.nixlore.dev>
References: <499653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499653/commits/fc4b065e244fc5f0eeb1728b98009d88997ba51b
X-GitHub-Login: SchahinRohani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/biomejs/biome/releases/tag/%40biomejs%2Fbiome%402.4.7
---
 pkgs/by-name/bi/biome/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/biome/package.nix b/pkgs/by-name/bi/biome/package.nix
index b81165b46371..1190635b4ed7 100644
--- a/pkgs/by-name/bi/biome/package.nix
+++ b/pkgs/by-name/bi/biome/package.nix
@@ -11,16 +11,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "biome";
-  version = "2.4.6";
+  version = "2.4.7";
 
   src = fetchFromGitHub {
     owner = "biomejs";
     repo = "biome";
     rev = "@biomejs/biome@${finalAttrs.version}";
-    hash = "sha256-xwnNTefv3E6Y27G8cSRNs9adXwzP2w3XK6xX1QEs60g=";
+    hash = "sha256-Ca1a8Q6YJpGUMZ3cbQkIndmeE10V7myB/3EQ4r3fa1o=";
   };
 
-  cargoHash = "sha256-Uf+W+f17DMKOYR/KYiyEd+RU/bPMq+itbpHfCAq+7R4=";
+  cargoHash = "sha256-z2JtrZkvlvfQGhhY3T3PIiXUq53bSb7Z8rgvGZPzPag=";
 
   nativeBuildInputs = [ pkg-config ];
 
