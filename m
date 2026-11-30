From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode-unstable-bin: 1.17.0+20261026git04cafbb29 -> 1.17.1+20261130git7999bc117
Date: Mon, 30 Nov 2026 17:24:08 +0000
Message-ID: <595678.patch.b68fa365d23f@nixpkgs.nixlore.dev>
In-Reply-To: <595678@nixpkgs.nixlore.dev>
References: <595678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595678/commits/b68fa365d23fda7c7274d3019af3796284181470
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renode-unstable-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/renode-unstable-bin/package.nix b/pkgs/by-name/re/renode-unstable-bin/package.nix
index 9c89bf9da81e..c9b5eda1f10e 100644
--- a/pkgs/by-name/re/renode-unstable-bin/package.nix
+++ b/pkgs/by-name/re/renode-unstable-bin/package.nix
@@ -6,11 +6,11 @@
 renode-bin.overrideAttrs (
   finalAttrs: _: {
     pname = "renode-unstable";
-    version = "1.17.0+20261026git04cafbb29";
+    version = "1.17.1+20261130git7999bc117";
 
     src = fetchurl {
       url = "https://builds.renode.io/renode-${finalAttrs.version}.linux.tar.gz";
-      hash = "sha256-phgMaYgn/MIcxS3cH5L47NsLmb/vWoSBKo6D/U3pdXA=";
+      hash = "sha256-h4w2gJtFLgfX9MVf4uGZBtX13sW0eqOHbYlc/pYCHag=";
     };
 
     passthru.updateScript = ./update.sh;
