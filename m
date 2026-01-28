From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-tar: 0.0.1-unstable-2026-01-08 -> 0-unstable-2026-01-28
Date: Wed, 28 Jan 2026 19:05:58 +0000
Message-ID: <484816.patch.d87843028f26@nixpkgs.nixlore.dev>
In-Reply-To: <484816@nixpkgs.nixlore.dev>
References: <484816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484816/commits/d87843028f2604f2424ebd3661b58805b54638fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-tar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-tar/package.nix b/pkgs/by-name/uu/uutils-tar/package.nix
index 31a8d514bc64..7e296e5dd65b 100644
--- a/pkgs/by-name/uu/uutils-tar/package.nix
+++ b/pkgs/by-name/uu/uutils-tar/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-tar";
-  version = "0.0.1-unstable-2026-01-08";
+  version = "0-unstable-2026-01-28";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "tar";
-    rev = "a73ac381d8fd78f8cb05236d26edfdae37a80ee3";
-    hash = "sha256-b8Nzp5zZuULH5YkCexVOPxioPiuauGL4+KarBAdVAd4=";
+    rev = "113912e981c979efb95b4112d218563fa0ef6329";
+    hash = "sha256-ZNK3dpdJx4L8un35LQPZgtXiPC6hcOTFIJ26YKAqSNg=";
   };
 
-  cargoHash = "sha256-UFRe+dBQhsV91tenZY4uqw9gs4ZqbYDtvBeA98dk3po=";
+  cargoHash = "sha256-cpYhIH6aYaWCcD8IA4iYuHMrcDCkLvkiwkwPc+UJw3g=";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
