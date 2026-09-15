From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epubcheck: 5.3.0 -> 5.4.0
Date: Tue, 15 Sep 2026 08:59:26 +0000
Message-ID: <563517.patch.67dbb986c286@nixpkgs.nixlore.dev>
In-Reply-To: <563517@nixpkgs.nixlore.dev>
References: <563517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563517/commits/67dbb986c2864110cb7d6e74bb799f26e3954add
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epubcheck/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ep/epubcheck/package.nix b/pkgs/by-name/ep/epubcheck/package.nix
index b4f59b2fc8aa..42155c57556f 100644
--- a/pkgs/by-name/ep/epubcheck/package.nix
+++ b/pkgs/by-name/ep/epubcheck/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "epubcheck";
-  version = "5.3.0";
+  version = "5.4.0";
 
   src = fetchzip {
     url = "https://github.com/w3c/epubcheck/releases/download/v${finalAttrs.version}/epubcheck-${finalAttrs.version}.zip";
-    sha256 = "sha256-wROsu/s0EuNQQsbMtxWVIwDZvDozBk/kfwxhivCIRAo=";
+    sha256 = "sha256-ZMxtRStoTrxg7+19rfTUjflR4alGQnFL/A9afbWNN3g=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
