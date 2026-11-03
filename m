From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-alertmanager: 0.33.1 -> 0.34.2
Date: Tue, 03 Nov 2026 01:58:11 +0000
Message-ID: <582514.patch.9193f93af4f4@nixpkgs.nixlore.dev>
In-Reply-To: <582514@nixpkgs.nixlore.dev>
References: <582514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582514/commits/9193f93af4f45b6d2ff5677b0cd4d585af897c0d
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-alertmanager/elm-ui.nix  | 2 +-
 pkgs/by-name/pr/prometheus-alertmanager/package.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-alertmanager/elm-ui.nix b/pkgs/by-name/pr/prometheus-alertmanager/elm-ui.nix
index 7c0422035e05..99fee0f743c1 100644
--- a/pkgs/by-name/pr/prometheus-alertmanager/elm-ui.nix
+++ b/pkgs/by-name/pr/prometheus-alertmanager/elm-ui.nix
@@ -26,7 +26,7 @@ buildNpmPackage (finalAttrs: {
     }
   );
 
-  npmDepsHash = "sha256-2flvNJXsOhE0k10Eu8kWo3p3aAABFB/f3yeYNrIztpw=";
+  npmDepsHash = "sha256-lQaBuiw0IHTLHwqOAwiC4LeNGrzAQFWScMzedKoGQbE=";
 
   nativeBuildInputs = [
     elmPackages.elm
diff --git a/pkgs/by-name/pr/prometheus-alertmanager/package.nix b/pkgs/by-name/pr/prometheus-alertmanager/package.nix
index 4116c98b671c..d6d74bb4738d 100644
--- a/pkgs/by-name/pr/prometheus-alertmanager/package.nix
+++ b/pkgs/by-name/pr/prometheus-alertmanager/package.nix
@@ -20,19 +20,19 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "alertmanager";
-  version = "0.33.1";
+  version = "0.34.2";
 
   src = fetchFromGitHub {
     owner = "prometheus";
     repo = "alertmanager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LGjBuZ7kbtABunEk2YyCKILsPS/0FlS/6Mf/2qVpseI=";
+    hash = "sha256-iOtR8wA9N63fop6ZqGN7AeJgGmSaUwUn552T8WHxtYc=";
   };
 
   postPatch = ''
     cp -r ${elmUi}/. ui/app/dist
   '';
-  vendorHash = "sha256-t5jQtccln3dfcHlnEOnLQHfjzfU9kY9Y7q+r4AigvBE=";
+  vendorHash = "sha256-YtFwsrlRVoMX4w7PoKpBbYq21lEOtzQt3jnLOdXk7VI=";
 
   subPackages = [
     "cmd/alertmanager"
