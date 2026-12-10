From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode-unstable-bin: 1.17.1+20261130git7999bc117 -> 1.17.1+20261210gita821b3141
Date: Thu, 10 Dec 2026 21:09:12 +0000
Message-ID: <600499.patch.4dbedf4267a2@nixpkgs.nixlore.dev>
In-Reply-To: <600499@nixpkgs.nixlore.dev>
References: <600499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600499/commits/4dbedf4267a2c53d7d89d32ab28326920d58d1a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renode-unstable-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/renode-unstable-bin/package.nix b/pkgs/by-name/re/renode-unstable-bin/package.nix
index c9b5eda1f10e..2b60d37b4a77 100644
--- a/pkgs/by-name/re/renode-unstable-bin/package.nix
+++ b/pkgs/by-name/re/renode-unstable-bin/package.nix
@@ -6,11 +6,11 @@
 renode-bin.overrideAttrs (
   finalAttrs: _: {
     pname = "renode-unstable";
-    version = "1.17.1+20261130git7999bc117";
+    version = "1.17.1+20261210gita821b3141";
 
     src = fetchurl {
       url = "https://builds.renode.io/renode-${finalAttrs.version}.linux.tar.gz";
-      hash = "sha256-h4w2gJtFLgfX9MVf4uGZBtX13sW0eqOHbYlc/pYCHag=";
+      hash = "sha256-OlC47MzBVp6MSfsf4sRjqytqUzRPnb7Z6ugXHfAOCDQ=";
     };
 
     passthru.updateScript = ./update.sh;
