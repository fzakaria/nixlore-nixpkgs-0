From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lldap: 0.6.3 -> 0.6.4
Date: Mon, 07 Dec 2026 11:22:06 +0000
Message-ID: <598719.patch.8382a031a6f4@nixpkgs.nixlore.dev>
In-Reply-To: <598719@nixpkgs.nixlore.dev>
References: <598719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598719/commits/8382a031a6f4d17dcb3fc87f9875d3adfc9bf9b5
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lldap/lldap/releases/tag/v0.6.4

(cherry picked from commit 93f2660eb0678eda77c6541424a6388c4f79735f)
---
 pkgs/by-name/ll/lldap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/lldap/package.nix b/pkgs/by-name/ll/lldap/package.nix
index 36b8a001853b..89233b892e1e 100644
--- a/pkgs/by-name/ll/lldap/package.nix
+++ b/pkgs/by-name/ll/lldap/package.nix
@@ -16,16 +16,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lldap";
-  version = "0.6.3";
+  version = "0.6.4";
 
   src = fetchFromGitHub {
     owner = "lldap";
     repo = "lldap";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-EafYBCorK5t8ZLoXTjqLg+Q6GDRZjalpRqSoVySdpOk=";
+    hash = "sha256-xRJ8hMuM7kBKzAEUg44iWiCAEghtHshsTEORrd3sba0=";
   };
 
-  cargoHash = "sha256-GhSoPDMsWRuW6SYS/QTPgsA7fBFup5C5+DBqnlFqwlQ=";
+  cargoHash = "sha256-fj4l9Feb7OITvfyJWsZcMn96w5LgzBCdpR5tQiKcWEU=";
   ## workaround for overrideAttrs on buildRustPackage
   ## see https://discourse.nixos.org/t/is-it-possible-to-override-cargosha256-in-buildrustpackage/4393/3
   cargoDeps = rustPlatform.fetchCargoVendor {
