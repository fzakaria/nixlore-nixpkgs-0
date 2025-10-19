From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.fff-nvim: remove unnecessary patch
Date: Sun, 19 Oct 2025 20:06:01 +0000
Message-ID: <453602.patch.8ec487d390bc@nixpkgs.nixlore.dev>
In-Reply-To: <453602@nixpkgs.nixlore.dev>
References: <453602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453602/commits/8ec487d390bc91277890b74bd4bccb142e6eaf8a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/fff-nvim/default.nix   | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
index cdc65b28f936..45a1fd7bf1a2 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
@@ -20,11 +20,6 @@ let
     pname = "fff-nvim-lib";
     inherit version src;
 
-    postPatch = ''
-      substituteInPlace $cargoDepsCopy/neo_frizbee*/src/lib.rs \
-        --replace-fail "#![feature(avx512_target_feature)]" ""
-    '';
-
     cargoHash = "sha256-ZZt4BlMgRik4LH92F5cgS84WI1Jeuw68jP+y1+QXfDE=";
 
     nativeBuildInputs = [
