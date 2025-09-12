From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages.botan-low: add maintainer
Date: Fri, 12 Sep 2025 12:19:49 +0000
Message-ID: <442357.patch.717ac3b883c8@nixpkgs.nixlore.dev>
In-Reply-To: <442357@nixpkgs.nixlore.dev>
References: <442357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442357/commits/717ac3b883c8f6bc0f518042d998a0a59f614e97
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `mikatammi` to maintainers

Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 +
 pkgs/development/haskell-modules/hackage-packages.nix            | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index ae771b56f435..29abaea91b2f 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -340,6 +340,7 @@ package-maintainers:
     - witch
   mikatammi:
     - botan-bindings
+    - botan-low
   mpscholten:
     - ihp-hsx
     - push-notify-apn
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index ad21d3db7deb..7dee0b5eb04b 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -114356,6 +114356,7 @@ self: {
       description = "Low-level Botan bindings";
       license = lib.licenses.bsd3;
       hydraPlatforms = lib.platforms.none;
+      maintainers = [ lib.maintainers.mikatammi ];
     }
   ) { };
 
