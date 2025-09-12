From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.botan-bindings: add maintainer
Date: Fri, 12 Sep 2025 12:19:48 +0000
Message-ID: <442357.patch.4a58ec0a791c@nixpkgs.nixlore.dev>
In-Reply-To: <442357@nixpkgs.nixlore.dev>
References: <442357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442357/commits/4a58ec0a791c2065dc9202f60f61f071c1b5579a
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `mikatammi` to maintainers

Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 ++
 pkgs/development/haskell-modules/hackage-packages.nix           | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 310ee2d4619d..ae771b56f435 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -338,6 +338,8 @@ package-maintainers:
     - tz
     - weeder
     - witch
+  mikatammi:
+    - botan-bindings
   mpscholten:
     - ihp-hsx
     - push-notify-apn
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 45910e661c6d..ad21d3db7deb 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -114311,6 +114311,7 @@ self: {
       libraryPkgconfigDepends = [ botan ];
       description = "Raw Botan bindings";
       license = lib.licenses.bsd3;
+      maintainers = [ lib.maintainers.mikatammi ];
     }
   ) { botan = null; };
 
