From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kftray: 0.36.0 -> 0.37.0
Date: Mon, 07 Dec 2026 04:56:54 +0000
Message-ID: <598603.patch.e98be9ec8b94@nixpkgs.nixlore.dev>
In-Reply-To: <598603@nixpkgs.nixlore.dev>
References: <598603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598603/commits/e98be9ec8b94030c5b64578191f1d39fa93f5efa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kf/kftray/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kf/kftray/package.nix b/pkgs/by-name/kf/kftray/package.nix
index 371c1a2aef15..587cec028af7 100644
--- a/pkgs/by-name/kf/kftray/package.nix
+++ b/pkgs/by-name/kf/kftray/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (
       substituteInPlace crates/kftray-helper/src/network.rs \
         --replace-fail '"/sbin/ip"' '"${lib.getExe' iproute2 "ip"}"'
     '';
-    cargoHash = finalAttrs.cargoDeps.hash or "sha256-81jl8EZpTwA9GkwO2UEfKGMWQakv5LPj86qAdkBE110=";
+    cargoHash = finalAttrs.cargoDeps.hash or "sha256-sbj9HQDhayKZiDKhbfZjxlytqpJ+i5WGpQNRj9XShBs=";
     kftrayBinaries = rustPlatform.buildRustPackage {
       pname = "kftray-binaries";
       cargoBuildFlags = [
@@ -69,13 +69,13 @@ stdenv.mkDerivation (
   in
   {
     pname = "kftray";
-    version = "0.36.0";
+    version = "0.37.0";
 
     src = fetchFromGitHub {
       owner = "hcavarsan";
       repo = "kftray";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-fsUCurLuTr+D5zN3U1A+VWjdWKPL4tVzFhrHhAsK4dk=";
+      hash = "sha256-Q1GEdRxVKmkpcSqd99Epxor3fxWZ7ocm9Zink1at52A=";
     };
 
     cargoRoot = "./";
