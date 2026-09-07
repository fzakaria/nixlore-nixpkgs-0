From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ada: enable `strictDeps`
Date: Mon, 07 Sep 2026 22:12:27 +0000
Message-ID: <561058.patch.1b3d9fa3af81@nixpkgs.nixlore.dev>
In-Reply-To: <561058@nixpkgs.nixlore.dev>
References: <561058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561058/commits/1b3d9fa3af81b0c27d56077fcf2a5ea346e606e0
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/ada/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ad/ada/package.nix b/pkgs/by-name/ad/ada/package.nix
index afe87ef939df..1c1b459b94ed 100644
--- a/pkgs/by-name/ad/ada/package.nix
+++ b/pkgs/by-name/ad/ada/package.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-TvjoLUKO2+YgS1mlyglLb+rBLTO/SWSBVA2S34Z6kMI=";
   };
 
+  strictDeps = true;
   nativeBuildInputs = [
     cmake
     validatePkgConfig
