From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] euphonica: build release profile
Date: Mon, 28 Jul 2025 21:51:03 +0000
Message-ID: <429200.patch.ad662d85a7a4@nixpkgs.nixlore.dev>
In-Reply-To: <429200@nixpkgs.nixlore.dev>
References: <429200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429200/commits/ad662d85a7a446089add7404131865c93afe5e36
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/euphonica/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/eu/euphonica/package.nix b/pkgs/by-name/eu/euphonica/package.nix
index 6a101d8d4817..42e2b06c490c 100644
--- a/pkgs/by-name/eu/euphonica/package.nix
+++ b/pkgs/by-name/eu/euphonica/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-zFGFmiPozfBSIYxCu4fHynb2eh9emfVPtj3grPAoZeA=";
   };
 
+  mesonBuildType = "release";
+
   nativeBuildInputs = [
     cargo
     meson
