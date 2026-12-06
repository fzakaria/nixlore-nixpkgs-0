From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marmite: 0.4.2 -> 0.4.3
Date: Sun, 06 Dec 2026 17:24:29 +0000
Message-ID: <598377.patch.d41e8c341aa3@nixpkgs.nixlore.dev>
In-Reply-To: <598377@nixpkgs.nixlore.dev>
References: <598377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598377/commits/d41e8c341aa34039251d5be0b6c8be701d9aad31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marmite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/marmite/package.nix b/pkgs/by-name/ma/marmite/package.nix
index 86a5f9c8c613..f9a7a1c3bfb5 100644
--- a/pkgs/by-name/ma/marmite/package.nix
+++ b/pkgs/by-name/ma/marmite/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "marmite";
-  version = "0.4.2";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "rochacbruno";
     repo = "marmite";
     tag = finalAttrs.version;
-    hash = "sha256-5oTwSsE5h5BmMh4Msx3qrre+vMLTxuZrTX42DsXuDr0=";
+    hash = "sha256-pCb1X5EYlX6TjJKZkmtEGSCVNVvhHmzO+Gn6J/j4OFw=";
   };
 
-  cargoHash = "sha256-/X3aGWL+YAJNeVyztl059RGUmfzlxO31HSOnG7SH/VU=";
+  cargoHash = "sha256-baIWBuwrFfxe1jE5dy+uBA6iHLSFGpUXYqjbXoTMVP4=";
 
   nativeBuildInputs = [ pkg-config ];
 
