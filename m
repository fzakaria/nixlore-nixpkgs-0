From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iotop-c: 1.31 -> 1.32
Date: Wed, 21 Oct 2026 00:44:39 +0000
Message-ID: <576613.patch.a40bd54ecd51@nixpkgs.nixlore.dev>
In-Reply-To: <576613@nixpkgs.nixlore.dev>
References: <576613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576613/commits/a40bd54ecd51b3fb3aa378986071bba0bcbb62ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iotop-c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/io/iotop-c/package.nix b/pkgs/by-name/io/iotop-c/package.nix
index cf3b45bffc82..6e1622a598c1 100644
--- a/pkgs/by-name/io/iotop-c/package.nix
+++ b/pkgs/by-name/io/iotop-c/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iotop-c";
-  version = "1.31";
+  version = "1.32";
 
   src = fetchFromGitHub {
     owner = "Tomas-M";
     repo = "iotop";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-zJI6zPkkd9GIpnAfRMVLR9Xqog0sgxTnO/NTN3hsjKU=";
+    sha256 = "sha256-ZmTrVxQrItQFhr87Wsob/KIM3uKD3NCXZD66E61soq4=";
   };
 
   nativeBuildInputs = [ pkg-config ];
